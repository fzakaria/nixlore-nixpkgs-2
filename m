From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Thu, 13 Apr 2023 13:56:23 +0000
Message-ID: <226008.rc1165562698@nixpkgs.nixlore.dev>
In-Reply-To: <226008.patch.feb891893453@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev> <226008.patch.feb891893453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#discussion_r1165562698
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "sha256-agvCl8c7LqGyIKe0K3PdzuBUqTJZtUr434134olbUMw=";
> +    #sha256 = lib.fakeSha256; # <-- dummy hash: after the first compilation this line will give an error and the correct hash. Replace lib.fakeSha256 with "givenhash". Or use nix-prefetch-git
> +  };
> +
> +
> +  # programs and libraries used by the new derivation at run-time
> +  buildInputs = [ qmake qtbase ];

```suggestion
  buildInputs = [ qtbase qttools qtserialbus qtserialport qtdeclarative ];
```
