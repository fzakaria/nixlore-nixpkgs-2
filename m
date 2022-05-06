From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Fri, 06 May 2022 11:30:36 +0000
Message-ID: <171640.rc866738871@nixpkgs.nixlore.dev>
In-Reply-To: <171640.patch.4165ae53920a@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.patch.4165ae53920a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r866738871
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/pygtk/default.nix b/pkgs/development/python2-modules/pygtk/default.nix
> @@ -24,6 +24,8 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  outputs = [ "out" "dev" ];

this probably breaks the use of this package in another python package. Can users of this package still find gtk2 pygobject2 pycairo ?
