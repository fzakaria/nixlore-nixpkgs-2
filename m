From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Fri, 01 Jan 2021 19:20:30 +0000
Message-ID: <107845.rc550797853@nixpkgs.nixlore.dev>
In-Reply-To: <107845.rc550729755@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.rc550729755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r550797853
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openbabel/default.nix b/pkgs/development/libraries/openbabel/default.nix
> @@ -1,34 +1,63 @@
> [...]
> +    '';
> +
> +  dontConfigure = true;
> +  dontInstall = true;
> +
> +  fixupPhase =
> +    ''
> +    patchelf --add-needed $out/libopenbabel.so.7 $out/lib/python$pythonMajorMinor/site-packages/openbabel/_openbabel.so

yep!
