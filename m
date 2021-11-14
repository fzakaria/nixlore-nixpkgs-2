From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wafHook: always enable parallel building
Date: Sun, 14 Nov 2021 13:27:22 +0000
Message-ID: <136641.rc748854557@nixpkgs.nixlore.dev>
In-Reply-To: <136641.rc748624341@nixpkgs.nixlore.dev>
References: <136641@nixpkgs.nixlore.dev> <136641.rc748624341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136641#discussion_r748854557
X-GitHub-Login: panicgh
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

I mark this conversation as resolved. Please reopen/open a new one if you strongly disagree and think further discussion is needed.
