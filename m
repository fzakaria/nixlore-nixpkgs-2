From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.tp_smapi: fix build for 6.4+
Date: Thu, 20 Jul 2023 19:04:28 +0000
Message-ID: <243933.rc1269857421@nixpkgs.nixlore.dev>
In-Reply-To: <243933.patch.55c8c196015a@nixpkgs.nixlore.dev>
References: <243933@nixpkgs.nixlore.dev> <243933.patch.55c8c196015a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243933#discussion_r1269857421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tp_smapi/default.nix b/pkgs/os-specific/linux/tp_smapi/default.nix
> @@ -1,18 +1,38 @@
> [...]
>      name = "tp-smapi-${version}";
>    };
>  
> +  patches = [
> +    # update DEFINE_SEMAPHORE usage for linux 6.4+
> +    # https://github.com/linux-thinkpad/tp_smapi/pull/45
> +    (fetchpatch {
> +      url = "https://github.com/linux-thinkpad/tp_smapi/commit/fbe6efd421e691ad451423cfe3013534f1d5681e.patch";

```suggestion
      url = "https://github.com/linux-thinkpad/tp_smapi/commit/0c3398b1acf2a2cabd9cee91dc3fe3d35805fa8b.patch";
```
that is the commit on the branch which makes this a tiny bit easier to track
