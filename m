From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: make dugite use the `git` in nixpkgs
Date: Tue, 12 Jul 2022 08:57:46 +0000
Message-ID: <177704.rc918723896@nixpkgs.nixlore.dev>
In-Reply-To: <177704.rc906755169@nixpkgs.nixlore.dev>
References: <177704@nixpkgs.nixlore.dev> <177704.rc906755169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177704#discussion_r918723896
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -29,6 +28,12 @@ stdenv.mkDerivation rec {
>      cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
>      cp -a ${appimageContents}/Logseq.desktop $out/share/applications/${pname}.desktop
>  
> +    # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
> +    chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite/git
> +    chmod +w $out/share/${pname}/resources/app/node_modules/dugite
> +    rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
> +    chmod -w $out/share/${pname}/resources/app/node_modules/dugite

yep, it is required:

```
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/libexec/git-core/git-unpack-file': Permission denied
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/libexec/git-core/git-diff-tree': Permission denied
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/libexec/git-core/git-gc': Permission denied
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/libexec/git-core/git-difftool--helper': Permission denied
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/libexec/git-core/git-fmt-merge-msg': Permission denied
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/libexec/git-core/git-bundle': Permission denied
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/libexec/git-core/git-index-pack': Permission denied
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/libexec/git-core/git-read-tree': Permission denied
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/ssl/cacert.pem': Permission denied
rm: cannot remove '/nix/store/70w6g7i1rzx1qwxg6b6iifsb25igrbbn-logseq-0.7.0/share/logseq/resources/app/node_modules/dugite/git/bin/git': Permission denied
error: builder for '/nix/store/ipkkn0y1r0gcyyyp2passxr32pjybzlv-logseq-0.7.0.drv' failed with exit code 1;
```

however:

```suggestion
    chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite
    rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
    chmod -w $out/share/${pname}/resources/app/node_modules/dugite
```

should do the same thing in 3 lines rather than 4, no?
