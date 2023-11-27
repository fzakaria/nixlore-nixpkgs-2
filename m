From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad-testing: init at 7.0-2024-01-07
Date: Mon, 27 Nov 2023 17:02:14 +0000
Message-ID: <255271.rc1406476500@nixpkgs.nixlore.dev>
In-Reply-To: <255271.rc1405143027@nixpkgs.nixlore.dev>
References: <255271@nixpkgs.nixlore.dev> <255271.rc1405143027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255271#discussion_r1406476500
X-GitHub-Login: pbsds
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

Consider the push-date
```
$ curl https://gitlab.com/api/v4/projects/kicad%2Fcode%2Fkicad/repository/commits/2627ca5db025d40933329af642df28c4a2193dbf | jq .created_at --raw-output
2023-01-24T16:08:09.000-05:00
```

There is a `created_at` key, an `authored_date` key and a `committed_date` key to pick between. I think the first one is our target
