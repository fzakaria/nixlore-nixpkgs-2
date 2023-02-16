From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Thu, 16 Feb 2023 20:45:21 +0000
Message-ID: <215905.rc1109005675@nixpkgs.nixlore.dev>
In-Reply-To: <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1109005675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    buildInputs = [ openssl.dev openssl ];
> +
> +    preConfigure = ''
> +      # replace the version number in the manifest
> +      sed -i 's;version = "0.0.0";version = "${version}";' Cargo.toml
> +      # replace the version in the lockfile, otherwise Nix complains
> +      sed -zi 's;name = "firefoxpwa"\nversion = "0.0.0";name = "firefoxpwa"\nversion = "${version}";' Cargo.lock
> +      # replace the version number in the profile template files

```suggestion
      sed -zi 's;name = "firefoxpwa"\nversion = "0.0.0";name = "firefoxpwa"\nversion = "${version}";' Cargo.lock
```
comments should explain the reasons behind a line, not what it is doing and the first comment is obvious.
