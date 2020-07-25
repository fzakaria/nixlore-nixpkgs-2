From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SL1ToPhoton: init at 0.1.3
Date: Sat, 25 Jul 2020 10:53:01 +0000
Message-ID: <93792.rc460392995@nixpkgs.nixlore.dev>
In-Reply-To: <93792.patch.6c169418afc3@nixpkgs.nixlore.dev>
References: <93792@nixpkgs.nixlore.dev> <93792.patch.6c169418afc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93792#discussion_r460392995
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sl1-to-photon/default.nix b/pkgs/applications/misc/sl1-to-photon/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +  mkdir -p $out/bin
> +  {
> +    echo '#!/usr/bin/env python'
> +    cat SL1_to_Photon.py
> +  } > $out/bin/sl1-to-photon
> +  chmod +x $out/bin/sl1-to-photon
> +  '';

```suggestion
  installPhase = ''
    install -D -m 0755 SL1_to_Photon.py $out/bin/${pname}
    sed -i '1i#!/usr/bin/env python' $out/bin/${pname}
  '';
```
