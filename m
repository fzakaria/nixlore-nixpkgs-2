From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust/lib: make arch and os functions respect target JSON
Date: Tue, 19 Jul 2022 22:31:53 +0000
Message-ID: <182031.rc925007591@nixpkgs.nixlore.dev>
In-Reply-To: <182031.patch.39811b1da9fb@nixpkgs.nixlore.dev>
References: <182031@nixpkgs.nixlore.dev> <182031.patch.39811b1da9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182031#discussion_r925007591
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -3,12 +3,14 @@
> [...]
> +    /**/ if platform ? rustc.platform then platform.rustc.platform.arch
> +    else if platform.isAarch32 then "arm"
>      else platform.parsed.cpu.name;
>  
>    # https://doc.rust-lang.org/reference/conditional-compilation.html#target_os
>    toTargetOs = platform:
> -    if platform.isDarwin then "macos"
> +    /**/ if platform ? rustc.platform then platform.rustc.platform.os or "none"

Like above, except the os field is optional in which case the default is "none".
