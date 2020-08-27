From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modem-manager-gui: 0.0.19.1 -> 0.0.20
Date: Thu, 27 Aug 2020 01:59:42 +0000
Message-ID: <96418.rc477912803@nixpkgs.nixlore.dev>
In-Reply-To: <96418.patch.22e9ad4654a4@nixpkgs.nixlore.dev>
References: <96418@nixpkgs.nixlore.dev> <96418.patch.22e9ad4654a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96418#discussion_r477912803
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -18,22 +18,14 @@
> [...]
> -    url = "https://linuxonly@bitbucket.org/linuxonly/modem-manager-gui";
> -    rev = "version ${version}";
> -    sha256 = "11iibh36567814h2bz41sa1072b86p1l13xyj670pwkh9k8kw8fd";
> +  src = fetchgit {
> +    url = "https://salsa.debian.org/debian/modem-manager-gui";
> +    rev = "upstream/${version}";
> +    sha256 = "1pjx4rbsxa7gcs628yjkwb0zqrm5xq8pkmp0cfk4flfk1ryflmgr";
>    };

you can use `fetchFromGitlab`
```
fetchFromGitlab {
  domain = "salsa.debian.org";
  owner =
  repo
  rev = 
  ...
```
