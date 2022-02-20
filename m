From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Flutter fixup
Date: Sun, 20 Feb 2022 16:48:50 +0000
Message-ID: <160942.rc810653755@nixpkgs.nixlore.dev>
In-Reply-To: <160942.patch.147a51467ade@nixpkgs.nixlore.dev>
References: <160942@nixpkgs.nixlore.dev> <160942.patch.147a51467ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160942#discussion_r810653755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -21,6 +21,20 @@ flutter.mkFlutterApp rec {
>      olm
>    ];
>  
> +  flutterExtraFetchCommands = ''
> +    M=$(echo $TMP/.pub-cache/hosted/pub.dartlang.org/matrix-*)
> +    sed "s|/usr/lib/x86_64-linux-gnu/libolm.so.3|${olm}/lib/libolm.so.3|g" -i $M/scripts/prepare.sh
> +    sed "s|if which flutter >/dev/null; then|exit; if which flutter >/dev/null; then|g" -i $M/scripts/prepare.sh

```suggestion
    sed -i $M/scripts/prepare.sh \
      -e "s|/usr/lib/x86_64-linux-gnu/libolm.so.3|${olm}/lib/libolm.so.3|g"  \
      -e "s|if which flutter >/dev/null; then|exit; if which flutter >/dev/null; then|g"
```
