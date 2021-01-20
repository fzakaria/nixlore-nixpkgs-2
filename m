From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 1.0.0 -> 1.1.1
Date: Wed, 20 Jan 2021 19:09:00 +0000
Message-ID: <110201.rc561207739@nixpkgs.nixlore.dev>
In-Reply-To: <110201.patch.201b24adc5ca@nixpkgs.nixlore.dev>
References: <110201@nixpkgs.nixlore.dev> <110201.patch.201b24adc5ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110201#discussion_r561207739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -1,23 +1,19 @@
> [...]
>  
> -  # NOTE: Tests are disabled due to unpackaged test dependency "Scruf".
> -  #       When bumping to 1.1.0, please re-enable and use:
> -  #checkInputs = [ cram git pytest ];
> -  #checkPhase = "pytest test.py";
> -  doCheck = false;
> +  checkInputs = [ cram git graphviz pytest ];
> +  checkPhase = "pytest test.py && cram test.cram";

```suggestion
  checkPhase = ''
    pytest test.py
    cram test.cram
  '';
```
