From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rmview: init at 2.1
Date: Sun, 10 Jan 2021 09:16:06 +0000
Message-ID: <108798.rc554536320@nixpkgs.nixlore.dev>
In-Reply-To: <108798.rc554101723@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev> <108798.rc554101723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798#discussion_r554536320
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  preFixup = ''
> +    wrapQtApp "$out/bin/rmview"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A fast live viewer for reMarkable 1 and 2";
> +    homepage = "https://github.com/bordaigorl/rmview";
> +    license = licenses.gpl3;

@thiagokokada I don't think that is true:

> Each version is given a distinguishing version number. If the Program specifies that a certain numbered version of the GNU General Public License “or any later version” applies to it, you have the option of following the terms and conditions either of that numbered version or of any later version published by the Free Software Foundation. If the Program does not specify a version number of the GNU General Public License, you may choose any version ever published by the Free Software Foundation.

So, it's only "or any later version" if: (1) the author explicitly specifies it's GPLv3 or later; or (2) if the author does not specify a version of the GPL at all.

The README states at the end `GPLv3`, so that's a specific version and it's thus `gpl3Only`, unless somewhere else in the project (source headers, project metadata, etc.) it is specified that the 'or any later version' applies to it.
