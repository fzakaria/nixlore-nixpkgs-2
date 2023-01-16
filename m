From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix issue 16182 `Error: _assignFirst found no valid variant!`
Date: Mon, 16 Jan 2023 20:18:12 +0000
Message-ID: <211082.rc1071558247@nixpkgs.nixlore.dev>
In-Reply-To: <211082.patch.c696a19bfa67@nixpkgs.nixlore.dev>
References: <211082@nixpkgs.nixlore.dev> <211082.patch.c696a19bfa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211082#discussion_r1071558247
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -4,16 +4,30 @@ preFixupHooks+=(_multioutDocs)
> [...]
> -        if [ -n "${!1-}" ]; then eval "${varName}"="$1"; return; fi
> -        shift
> +    for var in "$@"; do
> +        if [ -n "${!var-}" ]; then eval "${varName}"="${var}"; return; fi
>      done
> -    echo "Error: _assignFirst found no valid variant!"
> +    echo
> +    echo "error: _assignFirst: could not find a non-empty variable to assign to ${varName}. The following variables were all unset or empty: $*."

```suggestion
    echo "error: _assignFirst: could not find a non-empty variable to assign to ${varName}."
    echo "       The following variables were all unset or empty: $*."
```

We probably also want to list the variables one per line to make them stand out.
