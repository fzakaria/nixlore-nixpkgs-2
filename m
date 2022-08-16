From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazpaint: Mark as broken
Date: Tue, 16 Aug 2022 12:09:20 +0000
Message-ID: <181093.rc946695722@nixpkgs.nixlore.dev>
In-Reply-To: <181093.patch.a89da18b28c3@nixpkgs.nixlore.dev>
References: <181093@nixpkgs.nixlore.dev> <181093.patch.a89da18b28c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181093#discussion_r946695722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/lazpaint/default.nix b/pkgs/applications/graphics/lazpaint/default.nix
> @@ -45,24 +75,20 @@ in stdenv.mkDerivation rec {
> [...]
> +    wrapProgram $out/bin/lazpaint \
>        --prefix PATH : ${lib.makeBinPath [ python3 ]}
>    '';
>  
>    meta = with lib; {
> +    # Fails to start
> +    # https://github.com/bgrabitmap/lazpaint/issues/515
> +    broken = true;

broken goes last in meta and also we shouldn't update a package and then mark it broken because of this.
