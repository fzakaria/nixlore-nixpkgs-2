From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conv{bin,img,font}: init at {3.0,8.3,1.0}
Date: Thu, 29 Oct 2020 12:37:13 +0000
Message-ID: <102017.rc514224758@nixpkgs.nixlore.dev>
In-Reply-To: <102017.patch.fb3d79724278@nixpkgs.nixlore.dev>
References: <102017@nixpkgs.nixlore.dev> <102017.patch.fb3d79724278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102017#discussion_r514224758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/convimg/default.nix b/pkgs/tools/misc/convimg/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  checkPhase = ''
> +    cd test
> +    patchShebangs test.sh
> +    ./test.sh
> +    cd ..

```suggestion
    pushd test
    patchShebangs test.sh
    ./test.sh
    popd
```
