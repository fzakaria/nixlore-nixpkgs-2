From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: NixOS `nixpkgs` registry pin as `nixos`
Date: Mon, 24 Oct 2022 11:05:34 +0000
Message-ID: <197424.rc1003186991@nixpkgs.nixlore.dev>
In-Reply-To: <197424.patch.a2515f187d87@nixpkgs.nixlore.dev>
References: <197424@nixpkgs.nixlore.dev> <197424.patch.a2515f187d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197424#discussion_r1003186991
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -26,6 +26,7 @@
>                  system.nixos.versionSuffix =
>                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
>                  system.nixos.revision = final.mkIf (self ? rev) self.rev;
> +                nix.registry.nixos.flake = "${self}";

 - The nix registry (flake registry?) just reinvents `NIX_PATH` for the CLI. Both are extra namespaces that are set _implicitly_ through the environment, whether that's an env variable or a non-local file. Instead, we could remove the registry indirection by adding a `/etc/nixpkgs/flake.{nix,lock}`, so that we can do `nix shell /etc/nixpkgs#foo`? This makes the dependency obvious.

The other issues are of secondary importance, but I'll list them anyway because they correspond to requirements for a `/etc/nixpkgs` solution as well.

 - This line defeats lazy trees by unpacking the archive.
 - It does not seem to preserve flake metadata such as `sourceInfo`.
 - Closure size: this is only relevant for systems that need to be capable of evaluating. Many deployment tools do not require this feature. This includes `nixos-rebuild` with `--target-host`.
 - By depending on the Nixpkgs revision, we'll be creating more system generations where nothing changes except the Nixpkgs revision. This could lead to huge boot menus and unnecessary remote activations.
