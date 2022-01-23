From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a link to cntr docs in breakpointHook
Date: Sun, 23 Jan 2022 10:00:22 +0000
Message-ID: <156287.rc790253373@nixpkgs.nixlore.dev>
In-Reply-To: <156287.patch.9f54d00fe2a3@nixpkgs.nixlore.dev>
References: <156287@nixpkgs.nixlore.dev> <156287.patch.9f54d00fe2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156287#discussion_r790253373
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/breakpoint-hook.sh b/pkgs/build-support/setup-hooks/breakpoint-hook.sh
> @@ -4,6 +4,8 @@ breakpointHook() {
>  
>      echo -e "${red}build failed in ${curPhase} with exit code ${exitCode}${no_color}"
>      printf "To attach install cntr and run the following command as root:\n\n"
> -    sh -c "echo '   cntr attach -t command cntr-${out}'; while true; do sleep 99999999; done"
> +    echo '   cntr attach -t command cntr-${out}'

```suggestion
    echo "   cntr attach -t command cntr-${out}"
```
