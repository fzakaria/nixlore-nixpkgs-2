From: "esceral" <esceral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raysession: Add bash to buildInputs
Date: Thu, 27 Apr 2023 14:00:28 +0000
Message-ID: <227970.rc1179210074@nixpkgs.nixlore.dev>
In-Reply-To: <227970.rc1175475373@nixpkgs.nixlore.dev>
References: <227970@nixpkgs.nixlore.dev> <227970.rc1175475373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227970#discussion_r1179210074
X-GitHub-Login: esceral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
> @@ -24,7 +24,7 @@ buildPythonApplication rec {
>      which   # which to find lrelease.
>    ];
>    buildInputs = [ libjack2 ];
> -  propagatedBuildInputs = [ pydbus pyliblo pyqt5 ];
> +  propagatedBuildInputs = [ pydbus pyliblo pyqt5 bash ];

Could you elaborate?

Because I assumed I understood the difference between propagated vs not, but apparently I don't. I thought propagated is for anything needed at runtime, but that's not the case because Nix is magic.

So this leaves me puzzled as to what `propagatedBuildInputs` is actually *for*. Why do some dependencies go there and others don't? And what breaks if one messes this up?
