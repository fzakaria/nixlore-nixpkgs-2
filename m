From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 19 Jul 2023 00:28:00 +0000
Message-ID: <242397.rc1267414488@nixpkgs.nixlore.dev>
In-Reply-To: <242397.rc1267377200@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.rc1267377200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1267414488
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,92 @@
> [...]
> +    local flagsArray=(
> +        "${zigDefaultFlagsArray[@]}"
> +        $zigCheckFlags "${zigCheckFlagsArray[@]}"
> +    )
> +
> +    echoCmd 'check flags:' "${flagsArray[@]}"
> +    zig build test "${flagsArray[@]}"
> +    unset flagsArray

I have seen such pattern repeatedly. Maybe it is really unneeded.
