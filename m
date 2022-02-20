From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Flutter fixup
Date: Sun, 20 Feb 2022 16:49:17 +0000
Message-ID: <160942.rc810653833@nixpkgs.nixlore.dev>
In-Reply-To: <160942.patch.147a51467ade@nixpkgs.nixlore.dev>
References: <160942@nixpkgs.nixlore.dev> <160942.patch.147a51467ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160942#discussion_r810653833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -21,6 +21,20 @@ flutter.mkFlutterApp rec {
> [...]
> +    sed "s|if which flutter >/dev/null; then|exit; if which flutter >/dev/null; then|g" -i $M/scripts/prepare.sh
> +
> +    # debug
> +    # cat $M/scripts/prepare.sh
> +
> +    pushd $M
> +    chmod +x ./scripts/*.sh
> +    ./scripts/prepare.sh

If this is only done to execute one script we can also do

```suggestion
    bash scripts/prepare.sh
```
