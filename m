From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm-session-manager: Build from source; 1.2.331.0 -> 1.2.398.0
Date: Fri, 27 Jan 2023 04:18:09 +0000
Message-ID: <210082.rc1088571647@nixpkgs.nixlore.dev>
In-Reply-To: <210082.rc1088487438@nixpkgs.nixlore.dev>
References: <210082@nixpkgs.nixlore.dev> <210082.rc1088487438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210082#discussion_r1088571647
X-GitHub-Login: amarshall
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

Hi! Thanks for the review. Not sure why I had it at all, must have copied it from somewhere. It’s not needed though, so I’ve removed it as well as rebased on master and verified build and basic usage again.
