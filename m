From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Thu, 06 Apr 2023 14:26:32 +0000
Message-ID: <224855.rc1159875185@nixpkgs.nixlore.dev>
In-Reply-To: <224855.rc1158972731@nixpkgs.nixlore.dev>
References: <224855@nixpkgs.nixlore.dev> <224855.rc1158972731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224855#discussion_r1159875185
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -241,6 +241,10 @@ in (buildEnv {
>      then
>        faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) luahbtex --output-directory="$TEXMFSYSVAR"/web2c/luahbtex -ini -jobname=lualatex -progname=lualatex lualatex.ini
>      fi
> +    if [[ -f "$TEXMFSYSVAR"/web2c/luatex/dvilualatex.fmt ]]

I tried with ` FORCE_SOURCE_DATE=1 faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) fmtutil --sys --all | grep '^fmtutil' # too verbose` and did not get identical formats:
```
✗ diff -r /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227 /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227.check
diff -r /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227/share/texmf-var/luatex-cache/context/337b2763f83e995fd8c4b2060cf8809b/trees/34e907e83e4734fdd0891aeea1ce848e.lua /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227.check/share/texmf-var/luatex-cache/context/337b2763f83e995fd8c4b2060cf8809b/trees/34e907e83e4734fdd0891aeea1ce848e.lua
236926c236926
<  ["time"]="13:34:31",
---
>  ["time"]="13:36:26",
236928c236928
<  ["uuid"]="9b453641-4be9-9170-7d05-7a6057638383",
---
>  ["uuid"]="8764dc9c-4457-b9d1-e341-bcee37e8ce30",
Binary files /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227/share/texmf-var/luatex-cache/context/337b2763f83e995fd8c4b2060cf8809b/trees/34e907e83e4734fdd0891aeea1ce848e.luc and /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227.check/share/texmf-var/luatex-cache/context/337b2763f83e995fd8c4b2060cf8809b/trees/34e907e83e4734fdd0891aeea1ce848e.luc differ
diff -r /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227/share/texmf-var/luatex-cache/context/337b2763f83e995fd8c4b2060cf8809b/trees/d1267bcc3565ade491b8cdefafea14b8.lua /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227.check/share/texmf-var/luatex-cache/context/337b2763f83e995fd8c4b2060cf8809b/trees/d1267bcc3565ade491b8cdefafea14b8.lua
140c140
<  ["time"]="13:34:31",
---
>  ["time"]="13:36:26",
142c142
<  ["uuid"]="e96defac-4ba0-ad1f-eb32-2d1d299e5bc9",
---
>  ["uuid"]="5bcb6981-4360-bd08-26c0-c7eb360a3a01",
Binary files /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227/share/texmf-var/luatex-cache/context/337b2763f83e995fd8c4b2060cf8809b/trees/d1267bcc3565ade491b8cdefafea14b8.luc and /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227.check/share/texmf-var/luatex-cache/context/337b2763f83e995fd8c4b2060cf8809b/trees/d1267bcc3565ade491b8cdefafea14b8.luc differ
Binary files /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227/share/texmf-var/web2c/luahbtex/lualatex.fmt and /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227.check/share/texmf-var/web2c/luahbtex/lualatex.fmt differ
Binary files /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227/share/texmf-var/web2c/luatex/dvilualatex-dev.fmt and /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227.check/share/texmf-var/web2c/luatex/dvilualatex-dev.fmt differ
Binary files /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227/share/texmf-var/web2c/luatex/dvilualatex.fmt and /nix/store/yhha457n8mdss0wfzaipb8qgf2pq14dl-texlive-combined-full-2022.20221227.check/share/texmf-var/web2c/luatex/dvilualatex.fmt differ
```
I also cannot reproduce the documented behaviour in faketime's manpage:
```
➜ SOURCE_DATE_EPOCH=12345                                                                                                                                 
➜ faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) sh -c 'date; sleep 10; date'
Thu Jan  1 04:25:45 AM CET 1970
Thu Jan  1 04:25:55 AM CET 1970
```
I tried recreating the formats in a loop:
```
    for fmt in tex/tex tex/lollipop {luahbtex/,luatex/dvi}lualatex{,-dev}; do
      if [[ -e "$TEXMFSYSVAR"/web2c/"$fmt".fmt ]]; then
        echo Recreating "$fmt".fmt...
        FORCE_SOURCE_DATE=1 faketime '1980-01-01 00:00:00' fmtutil --sys --byfmt ''${fmt##*/} | grep '^fmtutil'
      fi
    done;
```
But this also didn't result in reproducible results on my machine without `faketime -f` even though the same faketime invocation works when calling the engine directly (and not through fmtutil).

`SOURCE_DATE_EPOCH` in combine is indeed 315532800 -- 1980-01-01T00:00:00+00:00. Using the snapshot date is fine, but since hardcoding 1980 also works, I'm not sure why we wouldn't just use that (it allows for slightly more compact commands).
