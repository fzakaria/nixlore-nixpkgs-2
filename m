From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 16:59:34 +0000
Message-ID: <241741.rc1254700657@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1254695008@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1254695008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254700657
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postConfigure = attrs.postConfigure or ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  buildPhase = attrs.buildPhase or ''
> +    runHook preBuild
> +    zig build ${lib.concatStringsSep " " (zigDefaultBuildFlags ++ zigBuildFlags)}

[this](https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1623970983) is my reasoning, I think we should hold off on making this customizable to avoid making breaking changes in 10 days
