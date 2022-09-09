From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovmfvartool: use as a python package
Date: Fri, 09 Sep 2022 00:27:24 +0000
Message-ID: <189869.rc966522693@nixpkgs.nixlore.dev>
In-Reply-To: <189869.patch.448c978c5eba@nixpkgs.nixlore.dev>
References: <189869@nixpkgs.nixlore.dev> <189869.patch.448c978c5eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189869#discussion_r966522693
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ovmfvartool/default.nix b/pkgs/applications/virtualization/ovmfvartool/default.nix
> @@ -1,28 +1,17 @@
> [...]
> -      --replace "/usr/bin/env python3" "${pythonPkg.interpreter}"
> -  '';
> -
> -  installPhase = ''
> -    mkdir -p $out/bin
> -    install -m 755 ovmfvartool $out/bin/
> -  '';
> +  propagatedBuildInputs = [ pyyaml ];

```suggestion
  # has no tests
  doCheck = false;

  pythonImportsCheck = [ "ovmfvartool" ];

```
