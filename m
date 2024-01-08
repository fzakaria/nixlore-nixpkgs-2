From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad-testing: init at 7.0-2024-01-07
Date: Mon, 08 Jan 2024 07:03:42 +0000
Message-ID: <255271.rc1444227130@nixpkgs.nixlore.dev>
In-Reply-To: <255271.rc1405143027@nixpkgs.nixlore.dev>
References: <255271@nixpkgs.nixlore.dev> <255271.rc1405143027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255271#discussion_r1444227130
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/update.sh b/pkgs/applications/science/electronics/kicad/update.sh
> @@ -97,32 +115,56 @@ printf "{\n"
> [...]
> -     || (${version} == "master" && -n ${check_unstable}) ]]; then
> +  if [[ (-n ${check_stable} && ${version} != "master" && ${version} != "testing") \
> +     || (-n ${check_testing} && ${version} == "testing") \
> +     || (-n ${check_unstable} && ${version} == "master" ) ]]; then
> +
> +    if [[ ${version} == "master" ]]; then
> +      pname="kicad-unstable"
> +      new_version="${now}"

implemented, seems to work as intended, thanks!

and sorry for such a late response
