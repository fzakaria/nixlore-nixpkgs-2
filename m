From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: init at 1.2.0
Date: Wed, 28 Oct 2020 15:50:12 +0000
Message-ID: <101945.rc513556242@nixpkgs.nixlore.dev>
In-Reply-To: <101945.patch.069e485c189e@nixpkgs.nixlore.dev>
References: <101945@nixpkgs.nixlore.dev> <101945.patch.069e485c189e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101945#discussion_r513556242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/OSCAR/default.nix b/pkgs/applications/misc/OSCAR/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ qtbase qttools qtserialport libGLU ];
> +  nativeBuildInputs = [ qmake ];
> +  postPatch = ''
> +    substituteInPlace oscar/oscar.pro --replace "/bin/bash" "${stdenv.shell}"
> +  '';
> +  qmakeFlags = [ "OSCAR_QT.pro" ];
> +
> +# help browser was removed 'temporarily' in https://gitlab.com/pholy/OSCAR-code/-/commit/57c3e4c33ccdd2d0eddedbc24c0e4f2969da3841

Can you move this next to the commented line?
