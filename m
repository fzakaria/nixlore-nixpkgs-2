From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: manpage location, app icon
Date: Wed, 02 Dec 2020 08:56:41 +0000
Message-ID: <105450.rc533995474@nixpkgs.nixlore.dev>
In-Reply-To: <105450.rc532754435@nixpkgs.nixlore.dev>
References: <105450@nixpkgs.nixlore.dev> <105450.rc532754435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105450#discussion_r533995474
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -56,13 +56,15 @@ python3.pkgs.buildPythonApplication rec {
>    postInstall = ''
>      rmdir $libdir/mcomix/mcomix
>      cp man/* $out/share/man/man1/
> +    mv $out/share/man/man1/mcomix.1 $out/share/man/man1/${pname}.1

There are two. One for the thumbnailer and one for the viewer.
And yes, the install manpage hook doesn't really make it better in this case, where the page has to be renamed.
