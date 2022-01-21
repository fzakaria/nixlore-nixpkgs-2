From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Fri, 21 Jan 2022 00:36:48 +0000
Message-ID: <126769.rc789254560@nixpkgs.nixlore.dev>
In-Reply-To: <126769.rc789234772@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev> <126769.rc789234772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#discussion_r789254560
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

> but `nixosSystem` knows better what `lib` should be

Whether that's actually better is a judgement that would depend on the outcome of the discussion.

Alternative explanations exists that make it not better: conflating `flake.lib` and `nixpkgs/lib` if they're considered separate concepts. They could be.

These requirements make my mind go in circles. It's awful and I need to stop.

I hope others can agree on what's actually good for users.
