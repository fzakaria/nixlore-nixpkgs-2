From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Tue, 18 May 2021 10:52:28 +0000
Message-ID: <123426.rc634265786@nixpkgs.nixlore.dev>
In-Reply-To: <123426.patch.a9b7300f6fac@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.patch.a9b7300f6fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r634265786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  dontBuild = true;
> +
> +  postPatch = ''
> +    ${myPatchElf "opt/brother/scanner/brscan5/brsaneconfig5"}
> +    ${myPatchElf "opt/brother/scanner/brscan5/brscan_cnetconfig"}
> +    ${myPatchElf "opt/brother/scanner/brscan5/brscan_gnetconfig"}
> +
> +    RPATH=${libusb1.out}/lib:${avahi-compat.out}/lib:${stdenv.cc.cc.lib}/lib:${gtk2}/lib:${glib.out}/lib

Please use makeLibPath instead.
