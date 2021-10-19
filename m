From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: set 'configurePlatforms = [];' to prepare for default change
Date: Tue, 19 Oct 2021 07:29:11 +0000
Message-ID: <142002.rc731571079@nixpkgs.nixlore.dev>
In-Reply-To: <142002.patch.85b1d6ff8906@nixpkgs.nixlore.dev>
References: <142002@nixpkgs.nixlore.dev> <142002.patch.85b1d6ff8906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142002#discussion_r731571079
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -110,6 +110,9 @@ let
>          sed -i 's,\(libswanted.*\)pthread,\1,g' Configure
>        '';
>  
> +    # Default perl does not support --host= & co.
> +    configurePlatforms = [];

I recall we're using [`cross-perl`](https://github.com/NixOS/nixpkgs/pull/142002/files#diff-b3ef69e9e5587523335d2d8bf1bb2d7430d749209376e4f20526376c0fd72c43L48) a few lines above this, which provides for these options: http://arsv.github.io/perl-cross/usage.html
