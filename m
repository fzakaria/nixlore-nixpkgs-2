From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: fix define-tag option
Date: Fri, 28 May 2021 21:00:48 +0000
Message-ID: <124799.rc641812951@nixpkgs.nixlore.dev>
In-Reply-To: <124799.patch.6b12cff0b574@nixpkgs.nixlore.dev>
References: <124799@nixpkgs.nixlore.dev> <124799.patch.6b12cff0b574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124799#discussion_r641812951
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -95,6 +105,16 @@ in {
>          '';
>        };
>  
> +      tags = mkOption {

feels like this would be better placed in the settings section as `server.define-tag` to avoid users defining it twice by accident. though that would require even more special-case code to not generate it twice by accident, which is somewhat less than ideal
