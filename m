From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 20:47:04 +0000
Message-ID: <256590.rc1340651162@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340454217@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340454217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340651162
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix b/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix
> @@ -1,11 +1,23 @@
> [...]
> +}:
> +
> +appleDerivation' stdenvBootstrap {
> +  meta.broken = stdenvBootstrap.cc.nativeLibc;
>  
>    nativeBuildInputs = lib.optionals (!headersOnly) [ bootstrap_cmds ];
> -  buildInputs = lib.optionals (!headersOnly) [ launchd ppp xpc IOKit eap8021x ];
> +  buildInputs = lib.optionals (!headersOnly) [ CF launchd ppp xpc IOKit eap8021x ];

I can add a comment explaining. The bootstrap stdenv doesn’t include CF, libresolv, or Csu. configd needs to use it because it’s a dependency of libresolv, but it also does need CF, so it adds it back as a `buildInput`.
