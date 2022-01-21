From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Fri, 21 Jan 2022 00:18:45 +0000
Message-ID: <126769.rc789248085@nixpkgs.nixlore.dev>
In-Reply-To: <126769.rc789234772@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev> <126769.rc789234772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#discussion_r789248085
X-GitHub-Login: ncfavier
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

Phrased differently, `eval-config.nix` has a safe default value for `lib`, but `nixosSystem` knows better what the default `lib` should be since it's in the process of defining it.
