From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3.pkgs: Migrate fetchers to use hash
Date: Fri, 03 Mar 2023 02:38:03 +0000
Message-ID: <219276.rc1123970849@nixpkgs.nixlore.dev>
In-Reply-To: <219276.rc1123969351@nixpkgs.nixlore.dev>
References: <219276@nixpkgs.nixlore.dev> <219276.rc1123969351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219276#discussion_r1123970849
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/compose_1.nix b/pkgs/applications/virtualization/docker/compose_1.nix
> @@ -13,7 +13,7 @@ buildPythonApplication rec {
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-TIzZ0h0jdBJ5PRi9MxEASe6a+Nqz/iwhO70HM5WbCbc=";
> +    hash = "sha256-TIzZ0h0jdBJ5PRi9MxEASe6a+Nqz/iwhO70HM5WbCbc=";

It is related, because awsebcli created a function to update the hash and I converted it to overwrite `hash` instead of `sha256`. It is also used to overwrite the hash for docker-compose.
