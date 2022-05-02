From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Mon, 02 May 2022 22:20:05 +0000
Message-ID: <103909.rc863230847@nixpkgs.nixlore.dev>
In-Reply-To: <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
References: <103909@nixpkgs.nixlore.dev> <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909#discussion_r863230847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transgui/default.nix b/pkgs/applications/networking/p2p/transgui/default.nix
> @@ -1,28 +1,34 @@
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      url =
> +        "https://patch-diff.githubusercontent.com/raw/transmission-remote-gui/transgui/pull/1354.patch";
> +      sha256 = "0w2x7gcxp5kqczdz7ckfqhdz9hhkm62k8gcws54d6km7x9vc1023";
> +    })
> +  ]; # TDDO: remove when transgui updates for transmission-daemon v3 rpc protocol

```suggestion
    # TDDO: remove when transgui updates for transmission-daemon v3 rpc protocol
    (fetchpatch {
      url = "https://github.com/transmission-remote-gui/transgui/commit/9275c3fb877dd753a1940d1b900630cdc09a0cc2.patch";
      sha256 = "0w2x7gcxp5kqczdz7ckfqhdz9hhkm62k8gcws54d6km7x9vc1023";
    })
  ];
```
