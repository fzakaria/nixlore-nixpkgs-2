From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRaspberryPi4: backport fix for C0 revisions
Date: Mon, 04 Oct 2021 18:33:33 +0000
Message-ID: <139865.rc721618085@nixpkgs.nixlore.dev>
In-Reply-To: <139865.patch.e2cca12aa546@nixpkgs.nixlore.dev>
References: <139865@nixpkgs.nixlore.dev> <139865.patch.e2cca12aa546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139865#discussion_r721618085
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -108,7 +108,12 @@ let
>        maintainers = with maintainers; [ dezgeg samueldr lopsided98 ];
>      } // extraMeta;
>    } // removeAttrs args [ "extraMeta" ]);
> -
> +  pi4ExtraPatches = [
> +    (fetchpatch {
> +      url = "https://patchwork.ozlabs.org/series/259129/mbox/";

Getting from the `mbox` url to the discussion page is not trivial (e.g. can't just remove `/mbox/` from the URL).

```suggestion
    # https://patchwork.ozlabs.org/project/uboot/patch/20210822143656.289891-1-sjoerd@collabora.com/
    (fetchpatch {
      url = "https://patchwork.ozlabs.org/series/259129/mbox/";
```
