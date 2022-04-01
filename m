From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Fri, 01 Apr 2022 09:44:46 +0000
Message-ID: <166537.rc840415893@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc840014774@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc840014774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840415893
X-GitHub-Login: tricktron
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

You are absolutely right👍.
