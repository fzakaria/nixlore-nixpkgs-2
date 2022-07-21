From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] moltenvk: refactor, update, and fix breakage
Date: Thu, 21 Jul 2022 20:51:35 +0000
Message-ID: <180988.rc927093169@nixpkgs.nixlore.dev>
In-Reply-To: <180988.rc917983382@nixpkgs.nixlore.dev>
References: <180988@nixpkgs.nixlore.dev> <180988.rc917983382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180988#discussion_r927093169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
> @@ -96,100 +83,107 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      -lSPIRV-Tools-opt \
> +      -lspirv-cross-msl \
> +      -lspirv-cross-core \
> +      -lspirv-cross-glsl"
> +
>      pushd MoltenVKShaderConverter
> -      /usr/bin/xcodebuild build \
> +      xcodebuild build \

> indenting between pushd and popd is a widely-accepted convention

I have never heard of that and it isn't written in our docs. You would add an extra indentation here if an if or subshell or similar would be used but not just because you think the commands could use it.

Can we please just follow the pretty simple formatting we are using right now without extra rules?
