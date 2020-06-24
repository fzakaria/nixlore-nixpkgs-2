From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Wed, 24 Jun 2020 11:49:38 +0000
Message-ID: <91255.rc444837465@nixpkgs.nixlore.dev>
In-Reply-To: <91255.patch.606e41f37a9c@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.patch.606e41f37a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r444837465
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    url = "https://github.com/icsharpcode/AvaloniaILSpy/releases/download/v${version}/ILSpy-linux-x64-Release.zip";
> +    sha256 = "1p1fkdkpbcqj2q4n7y241lzx98w33vmh4n2gahw7lbrrg1p7rxxa";
> +  };
> +
> +  installPhase = ''
> +    chmod a+x ILSpy
> +    mkdir -p $out/bin $out/share/applications
> +    cp ${./ILSpy.ico} $out/share/ILSpy.ico

Fetch the icon using `fetchurl` or similar instead of distributing a binary file with `nixpkgs`.
