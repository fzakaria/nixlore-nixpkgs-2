From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: add darwin platform
Date: Tue, 13 Sep 2022 21:40:17 +0000
Message-ID: <191091.rc970105296@nixpkgs.nixlore.dev>
In-Reply-To: <191091.patch.a10281bf401e@nixpkgs.nixlore.dev>
References: <191091@nixpkgs.nixlore.dev> <191091.patch.a10281bf401e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191091#discussion_r970105296
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -1,59 +1,85 @@
> [...]
> -    name = "${pname}-${version}.AppImage";
> +  meta = with lib; {
> +    description =
> +      "A local-first, non-linear, outliner notebook for organizing and sharing your personal knowledge base";
> +    homepage = "https://github.com/logseq/logseq";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ weihua ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];

```suggestion
    platforms = [ "x86_64-linux" "x86_64-darwin" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
