From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuifimanager: 2.3.4 -> 3.0.0
Date: Wed, 07 Jun 2023 19:53:28 +0000
Message-ID: <235635.rc1222089019@nixpkgs.nixlore.dev>
In-Reply-To: <235635.patch.5b482ad5b283@nixpkgs.nixlore.dev>
References: <235635@nixpkgs.nixlore.dev> <235635.patch.5b482ad5b283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235635#discussion_r1222089019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/tuifimanager/default.nix b/pkgs/applications/file-managers/tuifimanager/default.nix
> @@ -1,27 +1,35 @@
> [...]
>    '';
>  
> -  propagatedBuildInputs = with python3Packages; [ unicurses send2trash ];
> -  pythonImportsCheck = [ "TUIFIManager" ];
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.setuptools-scm
> +  ];

```suggestion
  nativeBuildInputs = with python3.pkgs; [
    setuptools
    setuptools-scm
  ];
```
