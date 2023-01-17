From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix issue 16182 `Error: _assignFirst found no valid variant!`
Date: Tue, 17 Jan 2023 10:05:33 +0000
Message-ID: <211082.rc1072009362@nixpkgs.nixlore.dev>
In-Reply-To: <211082.patch.c696a19bfa67@nixpkgs.nixlore.dev>
References: <211082@nixpkgs.nixlore.dev> <211082.patch.c696a19bfa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211082#discussion_r1072009362
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -4,16 +4,31 @@ preFixupHooks+=(_multioutDocs)
> [...]
> -        shift
> +    for var in "$@"; do
> +        if [ -n "${!var-}" ]; then eval "${varName}"="${var}"; return; fi
>      done
> -    echo "Error: _assignFirst found no valid variant!"
> +    echo
> +    echo "error: _assignFirst: could not find a non-empty variable to assign to ${varName}."
> +    echo "       The following variables were all unset or empty: $*."

```suggestion
    echo "       The following variables were all unset or empty:"
    echo "           $*"
```
