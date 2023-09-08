From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-07
Date: Fri, 08 Sep 2023 22:58:46 +0000
Message-ID: <253854.rc1320408501@nixpkgs.nixlore.dev>
In-Reply-To: <253854.rc1320371012@nixpkgs.nixlore.dev>
References: <253854@nixpkgs.nixlore.dev> <253854.rc1320371012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253854#discussion_r1320408501
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/setup-hook.sh b/pkgs/development/tools/build-managers/waf/setup-hook.sh
> @@ -18,7 +18,7 @@ wafConfigurePhase() {
>  
>      local flagsArray=(
>          $prefixFlag
> -        $wafConfigureFlags "${wafConfigureFlagsArray[@]}"
> +        $configureFlags "${configureFlagsArray[@]}"

I think what happened was:

1. first waf change was merged into staging
2. staging-next was cut from staging
3. second waf change reverting first waf was merged into staging

So the second change isn't on staging-next. :c 

An option would be to merge the second change from staging into staging-next or reverting the first change from staging-next.
