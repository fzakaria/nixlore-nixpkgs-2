From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm-session-manager: Build from source; 1.2.331.0 -> 1.2.398.0
Date: Fri, 27 Jan 2023 01:02:26 +0000
Message-ID: <210082.rc1088487438@nixpkgs.nixlore.dev>
In-Reply-To: <210082.patch.9c00800a68f2@nixpkgs.nixlore.dev>
References: <210082@nixpkgs.nixlore.dev> <210082.patch.9c00800a68f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210082#discussion_r1088487438
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -1,51 +1,37 @@
> [...]
>    installPhase = ''
> -    runHook preInstall
> -
> -    install -m755 -D ${archivePath}/bin/session-manager-plugin $out/bin/session-manager-plugin
> -
> -    runHook postInstall
> +    mkdir -p $out/bin
> +    cp "$NIX_BUILD_TOP/go/bin/sessionmanagerplugin-main" $out/bin/session-manager-plugin

Use of `$NIX_BUILD_TOP` is discouraged: https://github.com/NixOS/nixpkgs/issues/189691
