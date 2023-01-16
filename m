From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix issue 16182 `Error: _assignFirst found no valid variant!`
Date: Mon, 16 Jan 2023 20:19:45 +0000
Message-ID: <211082.rc1071558912@nixpkgs.nixlore.dev>
In-Reply-To: <211082.patch.c696a19bfa67@nixpkgs.nixlore.dev>
References: <211082@nixpkgs.nixlore.dev> <211082.patch.c696a19bfa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211082#discussion_r1071558912
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -4,16 +4,30 @@ preFixupHooks+=(_multioutDocs)
> [...]
> +    echo
> +    echo "error: _assignFirst: could not find a non-empty variable to assign to ${varName}. The following variables were all unset or empty: $*."
> +    if [ -z "${out:-}" ]; then
> +        echo '       If you do not want an "out" output in your derivation, make sure to define'
> +        echo '       the other specific required outputs. This can be achieved by picking one'
> +        echo "       of $* to add as an output."
> +        echo '       You do not have to remove "out" if you want to have a different default'
> +        echo '        output, as it is the first output in `outputs` that is the default output.'

```suggestion
        echo '       output, because the first output is taken as a default.'
```
