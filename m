From: "khrj" <khrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bootstrap-studio: init at 6.0.1
Date: Thu, 05 May 2022 11:59:28 +0000
Message-ID: <171290.rc865827789@nixpkgs.nixlore.dev>
In-Reply-To: <171290.rc865573651@nixpkgs.nixlore.dev>
References: <171290@nixpkgs.nixlore.dev> <171290.rc865573651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171290#discussion_r865827789
X-GitHub-Login: khrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bootstrap-studio/default.nix b/pkgs/development/web/bootstrap-studio/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchurl {
> +    url = "https://bootstrapstudio.io/releases/desktop/${version}/Bootstrap%20Studio.AppImage";
> +    sha256 = "sha256-piRqIB/bCF0IBZfXdlXrc7gmPTIUDbk8xhP7X5ozyWg=";
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit name src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit name src;

I'm not sure how that would work, wrapType2 only takes a name, src, and extraPkgs?
![image](https://user-images.githubusercontent.com/44947946/166918488-4e087eb7-562c-4d9a-8b5c-4829930442eb.png)
[Source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix)
