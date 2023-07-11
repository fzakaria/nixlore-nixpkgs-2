From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Tue, 11 Jul 2023 16:23:54 +0000
Message-ID: <238378.rc1259977468@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1257586097@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1257586097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1259977468
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/omorfi/default.nix b/pkgs/applications/misc/omorfi/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    hfst-ospell
> +  ];
> +
> +  propagatedBuildInputs = [
> +    hfst
> +    python3Packages.hfst-python
> +    icu
> +  ];

Looks like `hfst` is referenced in omorfi.pc (though it's referring to an incorrect include path), but `icu` isn't referred at all in either `omorfi` or `hfst` pkg-config files.
