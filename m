From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytapo: 2.9.2 -> 3.1.6
Date: Fri, 24 Feb 2023 14:09:46 +0000
Message-ID: <217847.rc1117057216@nixpkgs.nixlore.dev>
In-Reply-To: <217847.rc1116336824@nixpkgs.nixlore.dev>
References: <217847@nixpkgs.nixlore.dev> <217847.rc1116336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217847#discussion_r1117057216
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtp/default.nix b/pkgs/development/python-modules/rtp/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "rtp"
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python3.interpreter} -m unittest discover -s tests
> +    runHook postCheck
> +  '';

Just adding `unittestCheckHook` didn't worked therefore I went this way, but just learned about `unittestFlagsArray` and this works now without changing the checkPhase manually :)
