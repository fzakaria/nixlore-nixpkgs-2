From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Thu, 07 Jan 2021 13:44:49 +0000
Message-ID: <107268.rc553334772@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r553334772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +  dontUsePipInstall = true;
> +  dontUseSetuptoolsCheck = true;
> +
> +  preConfigure = ''
> +    # Don't want this contacting the git remote during the build
> +    substituteInPlace External/YAeHMOP/CMakeLists.txt --replace \
> +      'GIT_TAG master' \
> +      'DOWNLOAD_COMMAND true'

```suggestion
      'GIT_TAG master' 'DOWNLOAD_COMMAND true'
```
