From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: add tests
Date: Thu, 20 May 2021 16:35:41 +0000
Message-ID: <123802.rc636270527@nixpkgs.nixlore.dev>
In-Reply-To: <123802.patch.8803c45998da@nixpkgs.nixlore.dev>
References: <123802@nixpkgs.nixlore.dev> <123802.patch.8803c45998da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123802#discussion_r636270527
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -53,8 +54,14 @@ python3Packages.buildPythonApplication rec {
>      gappsWrapperArgs+=(--prefix PATH : "${makeBinPath [ cpio e2fsprogs file findutils gzip ]}")
>    '';
>  
> -  # Failed tests
> -  doCheck = false;
> +  checkInputs = [ pytest cpio cdrtools ];

Use `pytestCheckHook` (with `disabledTestPaths`) and you will be able to avoid overriding `checkPhase`.
