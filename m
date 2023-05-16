From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] backgroundremover: init at 0.2.1
Date: Tue, 16 May 2023 17:01:02 +0000
Message-ID: <231950.rc1195456156@nixpkgs.nixlore.dev>
In-Reply-To: <231950.patch.54421b01ce69@nixpkgs.nixlore.dev>
References: <231950@nixpkgs.nixlore.dev> <231950.patch.54421b01ce69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231950#discussion_r1195456156
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backgroundremover/default.nix b/pkgs/development/python-modules/backgroundremover/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    waitress
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "BackgroundRemover is a command line tool to remove background from image and video, made by nadermx to power https://BackgroundRemoverAI.com";

Is this just a command line tool, or is it also usable as a library?  If the former, it should use `buildPythonApplication`, be exposed from all-packages.nix, and live in a different directory.  If the latter, it should be exposed at the top level with `toPythonApplication`.  Here's the [relevant part of the manual](https://nixos.org/manual/nixpkgs/stable/#building-packages-and-applications). :)
