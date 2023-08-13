From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: workaround parallel build failure by building .po files sequentially
Date: Sun, 13 Aug 2023 20:45:02 +0000
Message-ID: <248886.rc1292853399@nixpkgs.nixlore.dev>
In-Reply-To: <248886.patch.eafc041a1944@nixpkgs.nixlore.dev>
References: <248886@nixpkgs.nixlore.dev> <248886.patch.eafc041a1944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248886#discussion_r1292853399
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -148,6 +148,12 @@ stdenv.mkDerivation rec {
>  
>        substituteInPlace ./configure --replace '/usr/share/fonts/unifont' '${unifont}/share/fonts'
>      '';
> +  postConfigure = ''

Trivial nit:

```suggestion

  postConfigure = ''
```

To better reflect the rest of the file.
