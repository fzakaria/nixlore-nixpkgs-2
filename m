From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kent: restore building version 404
Date: Wed, 12 Apr 2023 19:47:55 +0000
Message-ID: <206991.rc1164571145@nixpkgs.nixlore.dev>
In-Reply-To: <206991.patch.b3dd4ac8abd6@nixpkgs.nixlore.dev>
References: <206991@nixpkgs.nixlore.dev> <206991.patch.b3dd4ac8abd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206991#discussion_r1164571145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -24,13 +25,15 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace ./src/checkUmask.sh \
>        --replace "/bin/bash" "${bash}/bin/bash"
>  
>      substituteInPlace ./src/hg/sqlEnvTest.sh \
>        --replace "which mysql_config" "${which}/bin/which ${libmysqlclient}/bin/mysql_config"
> +
>    '';
> +  patches = [(fetchpatch { url = "https://github.com/ucscGenomeBrowser/kent/commit/316e4fd40f53c96850128fd65097a42623d1e736.patch"; sha256 = "sha256-wr3NP5qoSonKz1TLKtQyrTPErCOk2gC1RimcX0tE7cM="; })];

```suggestion
  '';

  patches = [
    (fetchpatch {
      url = "https://github.com/ucscGenomeBrowser/kent/commit/316e4fd40f53c96850128fd65097a42623d1e736.patch";
      sha256 = "sha256-wr3NP5qoSonKz1TLKtQyrTPErCOk2gC1RimcX0tE7cM=";
    })
  ];
```
