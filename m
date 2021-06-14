From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jquake: init at 1.6.1
Date: Mon, 14 Jun 2021 15:04:18 +0000
Message-ID: <126842.rc651032249@nixpkgs.nixlore.dev>
In-Reply-To: <126842.patch.9aa967338779@nixpkgs.nixlore.dev>
References: <126842@nixpkgs.nixlore.dev> <126842.patch.9aa967338779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126842#discussion_r651032249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jquake/default.nix b/pkgs/applications/misc/jquake/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    substituteInPlace JQuake.sh \
> +      --replace "java -jar " "exec ${jre8.outPath}/bin/java -jar $out/lib/"
> +
> +    # By default, an 'errors.log' file is created in the current directory.
> +    # cd into a temporary directory and let it be created there.
> +    substituteInPlace JQuake.sh \
> +      --replace "[JAR FOLDER]" "\$(mktemp -p /tmp -d jquake-errlog-XXX)"

```suggestion
    # By default, an 'errors.log' file is created in the current directory.
    # cd into a temporary directory and let it be created there.
    substituteInPlace JQuake.sh \
      --replace "java -jar " "exec ${jre8.outPath}/bin/java -jar $out/lib/" \
      --replace "[JAR FOLDER]" "\$(mktemp -p /tmp -d jquake-errlog-XXX)"
```
