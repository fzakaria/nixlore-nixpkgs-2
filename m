From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdds: Get source archives from gitlab
Date: Tue, 06 Dec 2022 04:03:58 +0000
Message-ID: <204729.rc1040433723@nixpkgs.nixlore.dev>
In-Reply-To: <204729.rc1040421966@nixpkgs.nixlore.dev>
References: <204729@nixpkgs.nixlore.dev> <204729.rc1040421966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204729#discussion_r1040433723
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mdds/default.nix b/pkgs/development/libraries/mdds/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "2.0.2";
>  
>    src = fetchurl {
> -    url = "https://kohei.us/files/${pname}/src/${pname}-${version}.tar.bz2";
> +    url = "https://gitlab.com/${pname}/${pname}/-/archive/${version}/mdds-${version}.tar.bz2";

try this out, the tarballs seems to be identical
```nix
fetchFromGitLab {
  owner = "mdds";
  repo = pname;
  rev = version;
  sha256 = "sha256-jCzF0REocpnP56LfY42zlGTXyKyz4GPovDshhrh4jyo=";
}
```
