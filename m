From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yor: init at 0.1.177
Date: Tue, 30 May 2023 17:11:32 +0000
Message-ID: <233612.rc1210579970@nixpkgs.nixlore.dev>
In-Reply-To: <233612.patch.664f51821a84@nixpkgs.nixlore.dev>
References: <233612@nixpkgs.nixlore.dev> <233612.patch.664f51821a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233612#discussion_r1210579970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/yor/default.nix b/pkgs/applications/networking/cluster/yor/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = false;
> +
> +  # https://github.com/bridgecrewio/yor/blob/main/set-version.sh
> +  preBuild = ''
> +    echo "Updating version file with new tag: ${version}"
> +    echo "package common" > src/common/version.go
> +    echo "" >> src/common/version.go
> +    echo "const Version = \"${version}\"" >> src/common/version.go

```suggestion
    echo "
    package common
    
    const Version = \"${version}\"" > src/common/version.go
```
