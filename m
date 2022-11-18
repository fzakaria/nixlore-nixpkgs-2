From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Fri, 18 Nov 2022 22:05:26 +0000
Message-ID: <201734.rc1026930364@nixpkgs.nixlore.dev>
In-Reply-To: <201734.rc1026628024@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev> <201734.rc1026628024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#discussion_r1026930364
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -250,5 +250,5 @@ Thirdly, it is because everything target-mentioning only exists to accommodate c
>  :::
>  
>  ::: {.note}
> -If one explores Nixpkgs, they will see derivations with names like `gccCross`. Such `*Cross` derivations is a holdover from before we properly distinguished between the host and target platforms—the derivation with “Cross” in the name covered the `build = host != target` case, while the other covered the `host = target`, with build platform the same or not based on whether one was using its `.nativeDrv` or `.crossDrv`. This ugliness will disappear soon.
> +If one explores Nixpkgs, they will see derivations with names like `gccCross`. Such `*Cross` derivations is a holdover from before we properly distinguished between the host and target platforms—the derivation with “Cross” in the name covered the `build = host != target` case, while the other covered the `host = target`, with build platform the same or not based on whether one was using its `.__spliced.buildHost` or `.__spliced.hostTarget`. This ugliness will disappear soon.

well there's `gccCrossLibcStdenv` `gccCrossStageStatic` `crossLibcStdenv`

i've removed the `This ugliness will disappear soon.`
