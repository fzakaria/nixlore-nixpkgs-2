From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] barman: 2.12 -> 2.15
Date: Sun, 24 Oct 2021 15:39:24 +0000
Message-ID: <142098.rc735135759@nixpkgs.nixlore.dev>
In-Reply-To: <142098.patch.08d0011f0b3c@nixpkgs.nixlore.dev>
References: <142098@nixpkgs.nixlore.dev> <142098.patch.08d0011f0b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142098#discussion_r735135759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
> @@ -1,29 +1,41 @@
> [...]
> +    pytestCheckHook
> +  ];
>  
> -  # Tests are not present in tarball
> -  checkPhase = ''
> -    $out/bin/barman --help > /dev/null
> -  '';
> +  propagatedBuildInputs = with pythonPackages; [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```
