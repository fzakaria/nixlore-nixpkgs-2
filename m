From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 01 Nov 2023 07:06:19 +0000
Message-ID: <231951.rc1378458580@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1375771767@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1375771767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1378458580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -91,6 +91,10 @@ rec {
>      isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
>      isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
>  
> +    isEfiEnvironment = [

Well all that matters is that isn't exactly the same, so that this PR can merge concurrently with the deprecation period for `isEfi`.

Also in general for every kernel `*-*-kernelname` we have `.isKernelName`, so having the predicate for `*-*-uefi` be `isUefi` is definitely "principle of least surprise".
