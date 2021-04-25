From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Sun, 25 Apr 2021 02:15:19 +0000
Message-ID: <120297.rc619736026@nixpkgs.nixlore.dev>
In-Reply-To: <120297.rc618938558@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.rc618938558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r619736026
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unifi-video/default.nix b/pkgs/servers/unifi-video/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mkdir -p $out
> +    cp -ar sbin $out/bin
> +    cp -ar lib share $out
> +    chmod +x $out/bin/*
> +    wrapProgram $out/bin/unifi-video --set JAVA_HOME "${jre8}" --prefix PATH : ${lib.makeBinPath [ jre8 lsb-release libcap utillinux]}
> +
> +#    runHook postInstall
> +  '';

committed this change and also fixed `runHook preinstall` -> `runHook preInstall`
