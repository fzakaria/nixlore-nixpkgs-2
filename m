From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 07 Apr 2022 11:06:32 +0000
Message-ID: <166858.rc845006031@nixpkgs.nixlore.dev>
In-Reply-To: <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r845006031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -1,64 +1,70 @@
> [...]
> +  name = "${pname}-${version}";
>  
> -    installShellCompletion --bash --name lxd go/src/github.com/lxc/lxd/scripts/bash/lxd-client
> -  '';
> +  paths = [ lxdBin ];
>  
> -  passthru.tests.lxd = nixosTests.lxd;
> +  postBuild = "wrapProgram $out/bin/lxd --prefix PATH : ${binPath}"

```suggestion
  postInstall = "wrapProgram $out/bin/lxd --prefix PATH : ${binPath}"
```
