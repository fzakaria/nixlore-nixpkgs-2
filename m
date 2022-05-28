From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ookla-speedtest: support darwin
Date: Sat, 28 May 2022 11:29:55 +0000
Message-ID: <175106.rc884123172@nixpkgs.nixlore.dev>
In-Reply-To: <175106.rc884119170@nixpkgs.nixlore.dev>
References: <175106@nixpkgs.nixlore.dev> <175106.rc884119170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175106#discussion_r884123172
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ookla-speedtest/default.nix b/pkgs/tools/networking/ookla-speedtest/default.nix
> @@ -13,6 +13,11 @@ let
>        url = "https://install.speedtest.net/app/cli/${pname}-${version}-linux-aarch64.tgz";
>        sha256 = "sha256-J2pAhz/hw8okohWAwvxkqpLtNY/8bbYHGhPQOo1DH9k=";
>      };
> +    x86_64-darwin = fetchurl {
> +      url = "https://install.speedtest.net/app/cli/${pname}-${version}.84-macosx-x86_64.tgz";
> +      sha256 = "sha256-FT925OUCortHDH98O0uK+qUOuYuxHoYhb8sai5JnbpQ=";
> +    };
> +    aarch64-darwin = x86_64-darwin;

@Kranzes that normals on macOS. Both binaries can be bundled into one.

![image](https://user-images.githubusercontent.com/6224096/170823555-6aff65eb-5807-4f9d-a6cb-9e148309bf1a.png)
