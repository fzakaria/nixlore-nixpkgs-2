From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mob: fix optional withSpeech under darwin
Date: Wed, 16 Mar 2022 12:36:25 +0000
Message-ID: <164371.rc827958886@nixpkgs.nixlore.dev>
In-Reply-To: <164371.patch.097b3eb3065b@nixpkgs.nixlore.dev>
References: <164371@nixpkgs.nixlore.dev> <164371.patch.097b3eb3065b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164371#discussion_r827958886
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mob/default.nix b/pkgs/applications/misc/mob/default.nix
> @@ -1,7 +1,7 @@
>  { lib
>  , buildGoPackage
>  , fetchFromGitHub
> -
> +, stdenv
>  , withSpeech ? true

```suggestion
, withSpeech ? !stdenv.isDarwin
```
