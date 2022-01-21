From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Fri, 21 Jan 2022 00:17:24 +0000
Message-ID: <126769.rc789247575@nixpkgs.nixlore.dev>
In-Reply-To: <126769.rc789234772@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev> <126769.rc789234772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#discussion_r789247575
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

Regardless of how we decide to organise the lib, I don't see a reason not to pass the "most accurate `lib`" to `eval-config.nix` (in this case `final`). If `nixosSystem` was defined in `nixpkgs/lib` as you suggest, surely it would have something like `{ lib = lib; } // args`, right? Otherwise we just force the user to add the `lib` argument themselves as soon as they want to use their own `lib` extensions in a module. I don't see how this is good architecture.

I think the decoupling debate is important and deserves its own issue/discussion/RFC if that's what it takes, but should be orthogonal to this PR.
