From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ookla-speedtest: support darwin
Date: Sat, 28 May 2022 10:53:16 +0000
Message-ID: <175106.rc884119170@nixpkgs.nixlore.dev>
In-Reply-To: <175106.patch.88ff55ebbc1f@nixpkgs.nixlore.dev>
References: <175106@nixpkgs.nixlore.dev> <175106.patch.88ff55ebbc1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175106#discussion_r884119170
X-GitHub-Login: cherryblossom000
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

Ookla provides a single universal macOS binary.
