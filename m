From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Mon, 27 Sep 2021 12:48:14 +0000
Message-ID: <107323.c927839318@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-927839318
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aanderse, I love this idea!

File copying functionality could be added to nixos-rebuild, which is the tool that has knowledge of both expressions and hosts.

To get the secret values you can either
  a. run `nix-instantiate` first, which can return both Nixlang values that are not in the store and a derivation path for toplevel. Only requires one evaluation
  b. run `nix-build`, then `nix-instantiate` in read-only mode to get the keys. This may be safer, but slower. The slowdown could be limited if you put a marker file or something in the `toplevel` output, indicating the presence of keys. The `nix-build` step needs to evaluate secrets metadata like permissions anyway, so this should be easy to add.
 
(Tangent: This marker file could be implemented as a flag in a generic metadata file in `toplevel`, something that could be shared with `nixosTest`'s need for metadata. A marker file is more bash-friendly and therefore nixos-rebuild-friendly.)

It'd be a good idea to reuse NixOps' options, but not its implementation. Its file watching logic should be replaced and simplified by systemd units.

Also I don't think we want to have a `keys` group. Systemd (or any root process) can copy the keys into the desired locations with precise permissions.

For copying the files, you'll want to send an archive instead of multiple files, because `scp` has high per-file latency.

If you allow the (extracted?) secrets archive "creation" to be pluggable, the same interface could be supported on arion. This could probably be added later though, with a little refactoring. The various deployment tools such as Arion and NixOps can extend the options to add extra secret sources besides the "Nix-builtin" text and file ones.

Regarding NixOps we have two options:
  a. Use the same option names and try to be as compatible as possible. NixOps could blacklist the NixOS module or only add its own when it detects an older NixOS.
  b. Use distinct option names and allow NixOps and/or its users to transition to the NixOS module at their own pace.
I think the latter is preferable because NixOps is already undergoing plenty of change with NixOps 2.

Another interesting idea is to integrate more directly with systemd-specific techniques, such as privileged execstart(pre) lines and/or LoadCredential.

That's more thought than I thought I had. For a first iteration, you could try to keep changes to `nixos-rebuild` minimal and implement NixOps-style keys using systemd units to take care of the final copying from a root-private location to the various locations, setting ownership and permissions.
