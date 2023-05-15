From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mjolnir: 1.5.0 -> 1.6.4, build with mkYarnPackage
Date: Mon, 15 May 2023 14:18:56 +0000
Message-ID: <232017.rc1193913196@nixpkgs.nixlore.dev>
In-Reply-To: <232017.patch.adede1eb03c4@nixpkgs.nixlore.dev>
References: <232017@nixpkgs.nixlore.dev> <232017.patch.adede1eb03c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232017#discussion_r1193913196
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mjolnir/default.nix b/pkgs/servers/mjolnir/default.nix
> @@ -1,67 +1,56 @@
> [...]
> +  postInstall = ''
> +    makeWrapper ${nodejs}/bin/node "$out/bin/mjolnir" \
> +      --add-flags "$out/libexec/mjolnir/deps/mjolnir/lib/index.js"
>    '';
>  
>    passthru = {
>      tests = {
>        inherit (nixosTests) mjolnir;

didn't get run because the test is marked broken
