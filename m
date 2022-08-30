From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacer: init at 1.1.0
Date: Tue, 30 Aug 2022 19:24:01 +0000
Message-ID: <188986.rc958850156@nixpkgs.nixlore.dev>
In-Reply-To: <188986.patch.789d1d424825@nixpkgs.nixlore.dev>
References: <188986@nixpkgs.nixlore.dev> <188986.patch.789d1d424825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188986#discussion_r958850156
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/stacer/default.nix b/pkgs/tools/system/stacer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [
> +    qtcharts
> +    qttranslations
> +  ];
> +
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +

```suggestion
  preConfigure = ''
    lrelease stacer/stacer.pro
  '';
 
  postInstall = ''
    install -Dm644 ../translations/*.qm -t $out/share/stacer/translations
  '';

```
