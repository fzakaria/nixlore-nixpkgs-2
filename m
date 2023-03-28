From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add aarch64-linux support
Date: Tue, 28 Mar 2023 19:59:20 +0000
Message-ID: <223607.rc1151093601@nixpkgs.nixlore.dev>
In-Reply-To: <223607.patch.716892066a14@nixpkgs.nixlore.dev>
References: <223607@nixpkgs.nixlore.dev> <223607.patch.716892066a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223607#discussion_r1151093601
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -73,7 +80,7 @@ stdenv.mkDerivation rec {
>      mainProgram = "Cypress";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.mit;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];

```suggestion
    platforms = lib.attrNames allBinaries;
```

Maybe the error was already kind of ok because of this line, but if so, this deduplication is still nice.
