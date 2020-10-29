From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: init at 1.2.0
Date: Thu, 29 Oct 2020 04:44:08 +0000
Message-ID: <101945.rc513964561@nixpkgs.nixlore.dev>
In-Reply-To: <101945.rc513556814@nixpkgs.nixlore.dev>
References: <101945@nixpkgs.nixlore.dev> <101945.rc513556814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101945#discussion_r513964561
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/OSCAR/default.nix b/pkgs/applications/misc/OSCAR/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "OSCAR-code";
> +    rev = "v${version}";
> +    sha256 = "10r37d8c2avr167n2s9lhld1c9hmckm444fq163z1jsy9jpid6mg";
> +  };
> +  buildInputs = [ qtbase qttools qtserialport libGLU ];
> +  nativeBuildInputs = [ qmake ];
> +  postPatch = ''
> +    substituteInPlace oscar/oscar.pro --replace "/bin/bash" "${stdenv.shell}"

In this particular case, it isn't a shebang: https://gitlab.com/pholy/OSCAR-code/-/blob/master/oscar/oscar.pro#L76-78
