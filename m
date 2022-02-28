From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Mon, 28 Feb 2022 10:12:06 +0000
Message-ID: <137939.rc815746565@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc718096348@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc718096348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r815746565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -44,7 +68,9 @@ in stdenv.mkDerivation rec {
>      inherit sha256;
>    };
>  
> -  nativeBuildInputs = [ variants.scons ];
> +  nativeBuildInputs = [ variants.scons ]
> +    ++ lib.optionals (stdenv.isLinux && versionAtLeast version "4.4") [ lzma ];

```suggestion
    ++ lib.optionals (versionAtLeast version "4.4") [ xz ];
```
