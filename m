From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rar: init at 6.0.2
Date: Wed, 29 Sep 2021 14:11:30 +0000
Message-ID: <139829.rc718557151@nixpkgs.nixlore.dev>
In-Reply-To: <139829.rc718110623@nixpkgs.nixlore.dev>
References: <139829@nixpkgs.nixlore.dev> <139829.rc718110623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139829#discussion_r718557151
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/rar/default.nix b/pkgs/tools/archivers/rar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "Utility for RAR archives";
> +    homepage = "https://www.rarlab.com/";
> +    license = licenses.unfree;

`dontDistribute`? I am seeing very small amount of packages that set this, and all of them seems to be modules that takes too long to build (not really related to license issues).

BTW, `licenses.unfree` seems to be what is recommended to be set: https://github.com/nixos/nixpkgs/blob/4559017b7336e6b6301f05eef9aeda48f2ab9b03/doc/stdenv/meta.chapter.md#liblicensesunfreeredistributable-unfree-redistributable-liblicensesunfreeredistributable-unfree-redistributable
