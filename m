From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: init at 150_28
Date: Mon, 10 Oct 2022 08:39:06 +0000
Message-ID: <194656.rc991037089@nixpkgs.nixlore.dev>
In-Reply-To: <194656.patch.fd41bc31b8cf@nixpkgs.nixlore.dev>
References: <194656@nixpkgs.nixlore.dev> <194656.patch.fd41bc31b8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194656#discussion_r991037089
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +  src = fetchurl {
> +    url = "https://builds.parsecgaming.com/package/parsec-linux.deb";
> +    sha256 = "1hfdzjd8qiksv336m4s4ban004vhv00cv2j461gc6zrp37s0fwhc";
> +  };
> +
> +  unpackPhase = ''
> +    dpkg-deb -x $src .
> +  '';

```suggestion
  unpackPhase = ''
    runHook preUnpack

    dpkg-deb -x $src .

    runHook postUnpack
  '';
```
