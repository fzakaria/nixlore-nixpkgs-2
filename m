From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Mon, 20 Mar 2023 07:24:09 +0000
Message-ID: <218171.rc1141712922@nixpkgs.nixlore.dev>
In-Reply-To: <218171.rc1141497213@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.rc1141497213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1141712922
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -66,46 +70,61 @@ buildGoModule rec {
> [...]
> +    data-compressed = runCommand "data-compressed" {
> +      nativeBuildInputs = [ brotli xorg.lndir ];
> +    } ''
> +      mkdir $out
> +      lndir ${forgejo.data}/ $out/
> +
> +      # Create static gzip and brotli files
> +      find -L $out -type f -regextype posix-extended -iregex '.*\.(css|html|js|svg|ttf|txt)' | while read file; do

Build error with this variant:
```
find -L $out -type f -regextype posix-extended -iregex '.*\.(css|html|js|svg|ttf|txt)' \
  -exec gzip --best --keep --force {} ';' \
  -exec brotli --best --keep --no-copy-stat {}
```
```
error: builder for '/nix/store/sjain6jfba0ipjwamx15a63x3460wlz1-data-compressed.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/b2gjap9zxk3cfcys43caa4hns85gf1nq-forgejo-1.18.5-0-data/templates/repo/find:
       > /nix/store/b2gjap9zxk3cfcys43caa4hns85gf1nq-forgejo-1.18.5-0-data/templates/repo/issue:
       > /nix/store/b2gjap9zxk3cfcys43caa4hns85gf1nq-forgejo-1.18.5-0-data/templates/repo/issue/view_content:
       > /nix/store/b2gjap9zxk3cfcys43caa4hns85gf1nq-forgejo-1.18.5-0-data/templates/repo/issue/fields:
       > /nix/store/b2gjap9zxk3cfcys43caa4hns85gf1nq-forgejo-1.18.5-0-data/templates/repo/issue/labels:
       > /nix/store/b2gjap9zxk3cfcys43caa4hns85gf1nq-forgejo-1.18.5-0-data/templates/repo/graph:
       > /nix/store/b2gjap9zxk3cfcys43caa4hns85gf1nq-forgejo-1.18.5-0-data/templates/repo/migrate:
       > /nix/store/b2gjap9zxk3cfcys43caa4hns85gf1nq-forgejo-1.18.5-0-data/templates/explore:
       > /nix/store/b2gjap9zxk3cfcys43caa4hns85gf1nq-forgejo-1.18.5-0-data/templates/base:
       > find: missing argument to `-exec'
       For full logs, run 'nix log /nix/store/sjain6jfba0ipjwamx15a63x3460wlz1-data-compressed.drv'.

```
