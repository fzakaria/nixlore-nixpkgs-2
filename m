From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Sun, 23 Jan 2022 19:26:28 +0000
Message-ID: <126769.rc790319844@nixpkgs.nixlore.dev>
In-Reply-To: <126769.rc789234772@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev> <126769.rc789234772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#discussion_r790319844
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -21,35 +21,13 @@
> [...]
> -                {
> -                  system.nixos.versionSuffix =
> -                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
> -                  system.nixos.revision = final.mkIf (self ? rev) self.rev;
> -                }
> -              ];
> +        nixosSystem = args:
> +          import ./nixos/lib/eval-config.nix ({ lib = final; } // args // {

Uh, yeah, I guess I remembered what you want when I wrote it and didn't think about it again since then.

Zooming out from the `lib = final` bit, that `nixos` attr is an experimental interface for testing and RFC 22-related refactoring. See https://github.com/NixOS/nixpkgs/pull/148456
