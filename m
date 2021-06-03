From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: 0.9.8-r13 -> 0.9.8-r14
Date: Thu, 03 Jun 2021 14:46:09 +0000
Message-ID: <125014.rc644857826@nixpkgs.nixlore.dev>
In-Reply-To: <125014.patch.9e95d55c5b46@nixpkgs.nixlore.dev>
References: <125014@nixpkgs.nixlore.dev> <125014.patch.9e95d55c5b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125014#discussion_r644857826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/libtorrent-jesec/default.nix b/pkgs/tools/networking/p2p/libtorrent-jesec/default.nix
> @@ -1,21 +1,25 @@
> [...]
>      owner = "jesec";
>      repo = "libtorrent";
>      rev = "v${version}";
> -    sha256 = "sha256-Eh5pMkSe9uO0dPRWDg2BbbRxxuvX9FM2/OReq/61ojc=";
> +    sha256 = "sha256-eIXVTbVOCRHcxSsLPvIm9F60t2upk5ORpDSOOYqTCJ4=";
>    };
>  
> +  patches = [ (fetchpatch { name = "test-fallback"; url = "https://github.com/jesec/libtorrent/commit/a38205ce06aadc9908478ec3a9c8aefd9be06344.patch"; sha256 = "sha256-2TyQ9zYWZw6bzAfVZzTOQSkfIZnDU8ykgpRAFXscEH0="; }) ];

```suggestion
  patches = [
    (fetchpatch {
      name = "test-fallback";
      url = "https://github.com/jesec/libtorrent/commit/a38205ce06aadc9908478ec3a9c8aefd9be06344.patch";
      sha256 = "sha256-2TyQ9zYWZw6bzAfVZzTOQSkfIZnDU8ykgpRAFXscEH0=";
    })
  ];
```
