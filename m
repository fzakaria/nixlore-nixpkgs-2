From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p3x-onenote: init at 2020.10.111
Date: Sun, 06 Sep 2020 15:03:21 +0000
Message-ID: <97055.rc484080550@nixpkgs.nixlore.dev>
In-Reply-To: <97055.rc484078512@nixpkgs.nixlore.dev>
References: <97055@nixpkgs.nixlore.dev> <97055.rc484078512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97055#discussion_r484080550
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +appimageTools.wrapType2 rec {
> +  inherit name src;
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/pixmaps $out/share/licenses/${name}
> +    cp ${appimageContents}/p3x-onenote.png $out/share/pixmaps/
> +    cp ${appimageContents}/p3x-onenote.desktop $out
> +    cp ${appimageContents}/LICENSE.electron.txt $out/share/licenses/${name}/LICENSE

That's my bad, I didn't know it'd change the name of the binary to `name`. I honestly didn't expect it to really, that seems odd. Do you know the reasoning behind it?

In any case, we should probably make wrapType2 able to handle pname and version so that this issue can be avoided entirely.
