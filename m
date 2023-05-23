From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loganalyzer: init at 23.5.1
Date: Tue, 23 May 2023 13:01:09 +0000
Message-ID: <232631.rc1202288638@nixpkgs.nixlore.dev>
In-Reply-To: <232631.patch.97c45e2f5b2f@nixpkgs.nixlore.dev>
References: <232631@nixpkgs.nixlore.dev> <232631.patch.97c45e2f5b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232631#discussion_r1202288638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/loganalyzer/default.nix b/pkgs/development/tools/loganalyzer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  installFlags = [ "INSTALL_ROOT=$(out)" ];
> +
> +  postInstall =
> +  # Create a lowercase symlink for Linux
> +  lib.optionalString stdenv.isLinux ''
> +    ln -s $out/bin/${appname} $out/bin/${pname}
> +  '';

```suggestion
  postInstall = ''
    ln -s $out/bin/LogAnalyzer $out/bin/loganalyzer
  '';
```
or does the path not exist on darwin?
