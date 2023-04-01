From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayfire: 0.7.2 -> 0.7.5
Date: Sat, 01 Apr 2023 18:54:41 +0000
Message-ID: <220714.rc1155156052@nixpkgs.nixlore.dev>
In-Reply-To: <220714.rc1154947654@nixpkgs.nixlore.dev>
References: <220714@nixpkgs.nixlore.dev> <220714.rc1154947654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220714#discussion_r1155156052
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
> @@ -1,20 +1,56 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/WayfireWM/wcm/releases/download/v${version}/wcm-${version}.tar.xz";
> -    sha256 = "19za1fnlf5hz4n4mxxwqcr5yxp6mga9ah539ifnjnqrgvj19cjlj";
> +  src = fetchFromGitHub {
> +    owner = "WayfireWM";
> +    repo = pname;
> +    rev = "v${version}";
> +    fetchSubmodules = true;

Wdisplays is not a library，it should be an optional runtime dependency.
https://github.com/WayfireWM/wcm/blob/63dd0e52a1928ce145582423d7af205b695a21e6/src/wcm.cpp#L1435-L1439
Building wdisplays in wcm is unnecessary
