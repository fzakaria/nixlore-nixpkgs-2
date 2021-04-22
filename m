From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 21:50:31 +0000
Message-ID: <119922.rc618761024@nixpkgs.nixlore.dev>
In-Reply-To: <119922.patch.e4b05fbf47cf@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.patch.e4b05fbf47cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618761024
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -89,14 +109,14 @@ let
> [...]
> +    nativeBuildInputs = with buildPackages.netbsd; [ bsdSetupHook ];
>  
>      skipIncludesPhase = true;
>  
>      postPatch = ''
>        patchShebangs configure
> -      ${make.postPatch}
> +      ${netbsd.make.postPatch}

is it possible to set this to `self.netbsd.make.postPatch` or `buildPackages.netbsd.make.postPatch`?  I realise it doesn't make a difference, but having two different versions of the package set around is making my brain hurt enough as it is, and by the time I've realised this is only looking at `postPatch` and so it doesn't make a difference, it's already startled me and got me thinking about a third version!

We use self elsewhere for `src` attrs.  Maybe we could even remove the `let netbsd = ...; in netbsd` construct entirely, so it's not possible to refer to bare netbsd at all?
