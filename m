From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 03:49:20 +0000
Message-ID: <124556.rc759833589@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r759833589
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,260 @@
> [...]
> +    local result n flag flags var
> +    var="argv_tmp"
> +    flags=("$@")
> +    for ((n = 0; n < ${#flags[*]}; n += 1)); do
> +        flag=$(escapeStringLiteral "${flags[$n]}")
> +        result="$result    ${var}[$((n+1))] = \"$flag\";"$'\n'
> +    done
> +    printf '    %s\n' "char **$var = malloc(sizeof(*$var) * ($((n+1)) + argc));"

it is admittedly not a great risk, but maybe `calloc` would be preferrable here?
