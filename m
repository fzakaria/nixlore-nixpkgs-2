From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: provide path to UEFI firmware
Date: Fri, 08 Apr 2022 08:30:32 +0000
Message-ID: <167836.c1092597653@nixpkgs.nixlore.dev>
In-Reply-To: <167836@nixpkgs.nixlore.dev>
References: <167836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167836#issuecomment-1092597653
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm very strongly against carrying a permanent patch.

What alternative do you propose?

 - I don't think writing a wrapper which sets `--extra-uefi-search-paths` is more maintainable (because the flag needs to be set conditionally only for the commands that expect it)
 - We can't override the list with ldflags and `-X` during build, as that only works for strings, not lists.
 - Hardcoding the path is similar to a `substituteInPlace` (of which we have plenty in nixpkgs), but safer to not silently regress.

> It's also bloating the package closure unnecessarily.

`talosctl cluster create` with `--provisioner qemu` isn't really usable without this patch. The UEFI firmware is 8MB. Considering `talosctl` itself is 94.8M, I'd say these 8M can be tolerated.
