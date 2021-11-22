From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwbasic: init at 3.20
Date: Mon, 22 Nov 2021 04:59:26 +0000
Message-ID: <146963.rc753945108@nixpkgs.nixlore.dev>
In-Reply-To: <146963.patch.fd5df16c244d@nixpkgs.nixlore.dev>
References: <146963@nixpkgs.nixlore.dev> <146963.patch.fd5df16c244d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146963#discussion_r753945108
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bwbasic/default.nix b/pkgs/development/interpreters/bwbasic/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    dos2unix configure
> +    patchShebangs configure
> +    chmod 700 configure
> +  '';
> +
> +  makeFlags = [
> +    "CFLAGS=\"-Wno-format-security\""
> +  ];

```suggestion
  hardeningDisable = [ "format" ];
```
