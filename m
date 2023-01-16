From: "hypevhs" <hypevhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git can't pull from http repositories when executed on buildFHSUserEnv
Date: Mon, 16 Jan 2023 02:49:20 +0000
Message-ID: <210223.c1383395213@nixpkgs.nixlore.dev>
In-Reply-To: <210223@nixpkgs.nixlore.dev>
References: <210223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210223#issuecomment-1383395213
X-GitHub-Login: hypevhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**tl;dr**: This is a known side-effect (IDK if I'd call it a "bug") of pure shells, the usual workaround doesn't apply with FHS.

I understand this issue has, at its core, nothing to do with Golang or Bazel.

I can reproduce the "unregistered scheme" error. If I also include `curl` into the FHSUserEnv, and try `curl https://example.com`, I get

> curl: (77) error setting certificate file: /no-cert-file.crt

So this issue _also_ has nothing to with Git; it's caused entirely by the lack of access to SSL certs in pure nix-shells. This is a known pain point. This is the same issue as #66716, except with one major distinction: The workaround, adding `cacert` to the pure shell, does not work with `buildFHSUserEnv`.

Why is that? Well in a normal pure nix-shell, adding `cacert` sets 3 env vars `SYSTEM_CERTIFICATE_PATH` `NIX_SSL_CERT_FILE` `SSL_CERT_FILE` thanks to its [setup-hook.sh](https://github.com/NixOS/nixpkgs/blob/a83ed85c14fcf242653df6f4b0974b7e1c73c6c6/pkgs/data/misc/cacert/setup-hook.sh). But this does not carry into the FHSUserEnv, these variables are unchanged within.

So, the workaround now involves passing these variables from the pure nix-shell into the FHSUserEnv.

@FranciscoKurpiel Can you try specifying a custom `runScript` like how [quartus-prime](https://github.com/NixOS/nixpkgs/blob/6fecd5a257327db6116b28acdfb45561e65e3dfa/pkgs/applications/editors/quartus-prime/default.nix#L89-L91) or [dropbox](https://github.com/NixOS/nixpkgs/blob/6fecd5a257327db6116b28acdfb45561e65e3dfa/pkgs/applications/networking/dropbox/default.nix#L48-L49) does it?
