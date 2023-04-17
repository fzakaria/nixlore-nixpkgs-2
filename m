From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 17 Apr 2023 18:42:30 +0000
Message-ID: <197547.rc1169138372@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1169130023@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1169130023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1169138372
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -791,6 +797,46 @@ rec {
>          };
>        };
>  
> +    configuration = { class ? null, allowUnknownClass ? false, allowLegacyType ? false }:

If we merge this simultaneously, we can use `types?configuration` as a simple test whether classes are supported.
I agree that it is technically separable though. Is my reason for inclusion good enough?
