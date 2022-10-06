From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: *Flags convert to list from str
Date: Thu, 06 Oct 2022 23:02:11 +0000
Message-ID: <194256.rc989545177@nixpkgs.nixlore.dev>
In-Reply-To: <194256.rc989491363@nixpkgs.nixlore.dev>
References: <194256@nixpkgs.nixlore.dev> <194256.rc989491363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194256#discussion_r989545177
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/release/maven-build.nix b/pkgs/build-support/release/maven-build.nix
> @@ -12,7 +12,7 @@
>  } @ args :
>  
>  let
> -  mvnFlags = "-Dmaven.repo.local=$M2_REPO ${if doTest then "" else "-Dmaven.test.skip.exec=true"} ${extraMvnFlags}";
> +  mvnFlags = builtins.toString [ "-Dmaven.repo.local=$M2_REPO" "${if doTest then "" else "-Dmaven.test.skip.exec=true"}" "${extraMvnFlags}" ];

`extraMvnFlags` is a string but github search shows only one non-nixpkgs usage of it so it should be fine to change it to a list 
https://github.com/search?p=6&q=extraMvnFlags&type=Code
https://github.com/taktoa/nix-packages/blob/master/packages/kframework/default.nix
@taktoa
