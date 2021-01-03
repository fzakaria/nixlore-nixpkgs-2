From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Updates
Date: Sun, 03 Jan 2021 02:29:18 +0000
Message-ID: <108261.rc550946067@nixpkgs.nixlore.dev>
In-Reply-To: <108261.patch.12338f6ca8c1@nixpkgs.nixlore.dev>
References: <108261@nixpkgs.nixlore.dev> <108261.patch.12338f6ca8c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108261#discussion_r550946067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wifish/default.nix b/pkgs/tools/networking/wifish/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  postFixup = let
> +    binpath = [ dialog gawk wpa_supplicant ];
> +  in ''
> +    wrapProgram ${placeholder "out"}/bin/wifish \
> +      --prefix PATH ":" ${stdenv.lib.makeBinPath binpath}
> +  '';

```suggestion
  postFixup = ''
    wrapProgram ${placeholder "out"}/bin/wifish \
      --prefix PATH ":" ${stdenv.lib.makeBinPath [ dialog gawk wpa_supplicant ]}
  '';
```
