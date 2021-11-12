From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wafHook: always enable parallel building
Date: Fri, 12 Nov 2021 22:38:53 +0000
Message-ID: <136641.rc748624341@nixpkgs.nixlore.dev>
In-Reply-To: <136641.patch.556ee949913f@nixpkgs.nixlore.dev>
References: <136641@nixpkgs.nixlore.dev> <136641.patch.556ee949913f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136641#discussion_r748624341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/wafHook/setup-hook.sh b/pkgs/development/tools/build-managers/wafHook/setup-hook.sh
> @@ -21,6 +21,11 @@ wafConfigurePhase() {
>      echoCmd 'configure flags' "${flagsArray[@]}"
>      python "$wafPath" "${flagsArray[@]}"
>  
> +    if ! [[ -v enableParallelBuilding ]]; then
> +        enableParallelBuilding=1
> +        echo "waf: enabled parallel building"

```suggestion
```
don't think we need to log that tbh.
