From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Thu, 31 Mar 2022 21:02:24 +0000
Message-ID: <166537.rc840014774@nixpkgs.nixlore.dev>
In-Reply-To: <166537.patch.be1232ea2ff0@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.patch.be1232ea2ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840014774
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/update.nix b/pkgs/development/compilers/graalvm/community-edition/update.nix
> @@ -0,0 +1,217 @@
> [...]
> +        awk -v drvName="$drvName" -i inplace \
> +        'NR>drvName {sub(/${graalVersion}/, "${newVersion}")} 1' ${defaultNixPath}
> +      ''
> +    else ''echo "No new version found. Skip updating."'';
> +
> +in
> +writeScript "update-graal.sh" ''
> +  #!${runtimeShell}

Doesn't this work?

```suggestion
writeShellScriptBin "update-graal.sh" ''
```
