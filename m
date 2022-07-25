From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Mon, 25 Jul 2022 22:23:31 +0000
Message-ID: <173681.rc929354535@nixpkgs.nixlore.dev>
In-Reply-To: <173681.rc923184935@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.rc923184935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r929354535
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make
> +    runHook postBuild
> +  '';
> +

I've been trying all the solutions I found in the nixpkgs repository and symlinking for a few days now, but without any success so far, the `TestMain` of the `test/e2e/e2e_test.go` keeps running and obviously fails, I don't know where to go at this point except skipping the check phase.

- [pkgs/tools/text/gucci/default.nix](https://github.com/NixOS/nixpkgs/blob/a14424e2fe541fd08a95b639b772f08c88080416/pkgs/tools/text/gucci/default.nix)
- [pkgs/applications/networking/cluster/clusterctl/default.nix](https://github.com/NixOS/nixpkgs/blob/a14424e2fe541fd08a95b639b772f08c88080416/pkgs/applications/networking/cluster/clusterctl/default.nix)
- [pkgs/tools/misc/git-town/default.nix](https://github.com/NixOS/nixpkgs/blob/a14424e2fe541fd08a95b639b772f08c88080416/pkgs/tools/misc/git-town/default.nix)
- [pkgs/tools/filesystems/go-mtpfs/default.nix](https://github.com/NixOS/nixpkgs/blob/a14424e2fe541fd08a95b639b772f08c88080416/pkgs/tools/filesystems/go-mtpfs/default.nix)
- [pkgs/applications/version-management/git-and-tools/gitbatch/default.nix](https://github.com/NixOS/nixpkgs/blob/a14424e2fe541fd08a95b639b772f08c88080416/pkgs/applications/version-management/git-and-tools/gitbatch/default.nix)

I need help (っ °Д °;)っ
