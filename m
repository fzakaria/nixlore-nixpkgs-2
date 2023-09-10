From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use rcodesign verification on Xcode
Date: Sun, 10 Sep 2023 04:23:59 +0000
Message-ID: <254330.rc1320689353@nixpkgs.nixlore.dev>
In-Reply-To: <254330.patch.3b692c3ed0ba@nixpkgs.nixlore.dev>
References: <254330@nixpkgs.nixlore.dev> <254330.patch.3b692c3ed0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254330#discussion_r1320689353
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
> @@ -14,7 +14,9 @@ let requireXcode = version: sha256:
>                rm -rf ${xip}
>                pbzx -n Content | cpio -i
>                rm Content Metadata
> +              rcodesign verify Xcode.app/Contents/MacOS/Xcode

Like the tools above in the linux case, `rcodesign` is bundled with nixpkgs, but I'm not sure how to leverage that here.

Referencing the derivations (e.g. `"${rcodesign}/result/bin/rcodesign"`) would allow copy-pasting the lines but force the builds ahead of time even if the user decided not to take this step.
