From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 06:24:44 +0000
Message-ID: <133542.rc1451966737@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc689795618@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc689795618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1451966737
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32563,7 +32565,9 @@ with pkgs;
>  
>    linkchecker = callPackage ../tools/networking/linkchecker { };
>  
> -  tomb = callPackage ../os-specific/linux/tomb {};
> +  tomb = callPackage ../os-specific/linux/tomb {
> +    pinentry = pinentry-curses;

Yup, this not what we want. Have to revisit this and use the UI toolkit the respective software is using anyway.
