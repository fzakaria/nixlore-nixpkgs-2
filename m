From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Wed, 09 Jun 2021 06:49:15 +0000
Message-ID: <126145.rc648014292@nixpkgs.nixlore.dev>
In-Reply-To: <126145.rc647289255@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.rc647289255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r648014292
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, ffmpeg
> +, proj
> +, perl532
> +, unscii
> +, python
> +, libGL
> +, libGLU
> +, x11

Actually it seems like xlibsWrapper shouldn't be used in general.

https://github.com/NixOS/nixpkgs/blob/15c093a16789a66befd3acb56a6bc18441b7b2b8/pkgs/top-level/all-packages.nix#L18617-L18618

Could you remove it and manually add whatever X11-relevant libraries it asks for?
