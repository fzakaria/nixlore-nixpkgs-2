From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] php: bump packages
Date: Wed, 21 Dec 2022 18:19:48 +0000
Message-ID: <207092.rc1054694854@nixpkgs.nixlore.dev>
In-Reply-To: <207092.patch.c7926fa614d9@nixpkgs.nixlore.dev>
References: <207092@nixpkgs.nixlore.dev> <207092.patch.c7926fa614d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207092#discussion_r1054694854
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
> @@ -29,5 +29,6 @@ mkDerivation {
>      license = licenses.mit;
>      homepage = "https://github.com/box-project/box";
>      maintainers = with maintainers; [ jtojnar ] ++ teams.php.members;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

PHAR is closer to a tarball containing plain-text PHP scripts (+ bootstrap script, possibly compressed) so it is not really native code. Since the scripts would be executed by PHP interpreter/JIT compiler, `binaryBytecode` sounds closer to me. But it does not really fit either – the code is still in plaintext form inside the archive.

cc @risicle Maybe we need new provenance like `sourceInBinaryArtefact`.
