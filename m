From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.3 -> 0.4
Date: Sun, 13 Sep 2020 17:22:28 +0000
Message-ID: <97711.rc487554670@nixpkgs.nixlore.dev>
In-Reply-To: <97711.patch.e424c4f740f3@nixpkgs.nixlore.dev>
References: <97711@nixpkgs.nixlore.dev> <97711.patch.e424c4f740f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97711#discussion_r487554670
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -2,18 +2,26 @@
> [...]
>  
> +  # For reproducible builds
> +  # This change has been accepted upstream so this can be removed next release (0.5)
> +  # https://gitlab.com/CalcProgrammer1/OpenRGB/-/commit/f1b7b8ba900db58a1119d8d3e21c1c79de5666aa
> +  postPatch = ''
> +    substituteInPlace OpenRGB.pro \
> +    --replace 'date -R' 'date -R -d "@''${SOURCE_DATE_EPOCH:-$(date +%s)}"'
> +  '';

```suggestion
  patches = [
    # Make build SOURCE_DATE_EPOCH aware, merged in master
    (fetchpatch {
      url = "https://gitlab.com/CalcProgrammer1/OpenRGB/-/commit/f1b7b8ba900db58a1119d8d3e21c1c79de5666aa.patch";
      sha256 = "17m1hn1kjxfcmd4p3zjhmr5ar9ng0zfbllq78qxrfcq1a0xrkybx";
    })
  ];
```
