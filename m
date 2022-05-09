From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.twisted: adopt, run tests
Date: Mon, 09 May 2022 00:59:56 +0000
Message-ID: <171890.rc867569037@nixpkgs.nixlore.dev>
In-Reply-To: <171890@nixpkgs.nixlore.dev>
References: <171890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171890#discussion_r867569037
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -60,7 +60,8 @@ python3Packages.buildPythonApplication rec {
>      html5lib magic-wormhole netifaces pyasn1 pycrypto pyutil pyyaml recommonmark
>      service-identity simplejson sphinx_rtd_theme testtools treq twisted zfec
>      zope_interface
> -  ];
> +  ] ++ twisted.extras-require.tls
> +    ++ twisted.extras-require.conch;

fwiw I have been trying to adopt this package but I can't get a review on https://github.com/NixOS/nixpkgs/pull/166601/files
