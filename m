From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Sun, 17 Oct 2021 15:26:31 +0000
Message-ID: <140701.rc730432799@nixpkgs.nixlore.dev>
In-Reply-To: <140701.rc730404629@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev> <140701.rc730404629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#discussion_r730432799
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -12,11 +10,11 @@ let
> [...]
> -  version = "1.9.2";
> +  inherit (data) version;
>  
>    src = fetchurl {
>      url = "https://github.com/vector-im/element-web/releases/download/v${version}/element-v${version}.tar.gz";
> -    sha256 = "sha256-Qkn0vyZGvBAeOfTzxydWzjFQJwY39INAhwZNX4xsM7U=";
> +    sha256 = data.webHash;
>    };

I can:

- split it into seperate element-web and element-desktop update scripts and add each as `passthru.updateScript`
- leave as it is => combined update script run locally by package maintainers
- add the current (combined) update script as `passthru.updateScript` on element-desktop

Just let me know which option you prefer
