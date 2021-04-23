From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Fri, 23 Apr 2021 04:58:15 +0000
Message-ID: <120297.rc618937896@nixpkgs.nixlore.dev>
In-Reply-To: <120297.patch.e1438cae5395@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.patch.e1438cae5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r618937896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/jsvc/default.nix b/pkgs/tools/system/jsvc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp jsvc $out/bin/jsvc
> +    chmod +x $out/bin/jsvc
> +    wrapProgram $out/bin/jsvc --set JAVA_HOME "${pkgs.jre}"

```suggestion
    wrapProgram $out/bin/jsvc --set JAVA_HOME "${jre}"
```
