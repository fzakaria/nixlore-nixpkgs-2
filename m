From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 17:12:08 +0000
Message-ID: <256590.rc1340454217@nixpkgs.nixlore.dev>
In-Reply-To: <256590.patch.0d3552a822f5@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.patch.0d3552a822f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340454217
X-GitHub-Login: toonn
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

How has CF become a required buildInput? Is that the stdenvBootstrap change?
