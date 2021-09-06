From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Mon, 06 Sep 2021 15:59:08 +0000
Message-ID: <136897.rc702991057@nixpkgs.nixlore.dev>
In-Reply-To: <136897.patch.bc4d8649d9de@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev> <136897.patch.bc4d8649d9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#discussion_r702991057
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix b/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ cups ghostscript dpkg a2ps gawk ];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    dpkg-deb -x ${cupsdeb} $out

```suggestion
  unpackPhase = ''
    dpkg-deb -x ${cupsdeb} $out
  ''
```
