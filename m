From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: init at 1.2.0
Date: Wed, 28 Oct 2020 15:50:34 +0000
Message-ID: <101945.rc513556533@nixpkgs.nixlore.dev>
In-Reply-To: <101945.patch.069e485c189e@nixpkgs.nixlore.dev>
References: <101945@nixpkgs.nixlore.dev> <101945.patch.069e485c189e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101945#discussion_r513556533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/OSCAR/default.nix b/pkgs/applications/misc/OSCAR/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "10r37d8c2avr167n2s9lhld1c9hmckm444fq163z1jsy9jpid6mg";
> +  };
> +  buildInputs = [ qtbase qttools qtserialport libGLU ];
> +  nativeBuildInputs = [ qmake ];
> +  postPatch = ''
> +    substituteInPlace oscar/oscar.pro --replace "/bin/bash" "${stdenv.shell}"
> +  '';
> +  qmakeFlags = [ "OSCAR_QT.pro" ];

```suggestion
  '';

  qmakeFlags = [ "OSCAR_QT.pro" ];
```
