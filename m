From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Qt: Do not require mkDerivation
Date: Sun, 24 Jan 2021 16:22:56 +0000
Message-ID: <108888.rc563315588@nixpkgs.nixlore.dev>
In-Reply-To: <108888.rc559768798@nixpkgs.nixlore.dev>
References: <108888@nixpkgs.nixlore.dev> <108888.rc559768798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108888#discussion_r563315588
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -39,6 +40,7 @@ stdenv.mkDerivation {
>  
>    name = "qtbase-${version}";
>    inherit qtCompatVersion src version;
> +  inherit debug;

I don't know, that didn't used to be the case. This isn't a new option. The only thing "new" here, is that Qt will remember which option it was built with so that we don't have to pass a debug flag into every package that depends on it.
