From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: also check certificate when using all zero hash
Date: Sat, 01 Jan 2022 13:56:46 +0000
Message-ID: <152608.rc777111262@nixpkgs.nixlore.dev>
In-Reply-To: <152608.patch.bbf17b9fc658@nixpkgs.nixlore.dev>
References: <152608@nixpkgs.nixlore.dev> <152608.patch.bbf17b9fc658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152608#discussion_r777111262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -139,7 +139,7 @@ stdenvNoCC.mkDerivation {
>    # New-style output content requirements.
>    inherit (hash_) outputHashAlgo outputHash;
>  
> -  SSL_CERT_FILE = if hash_.outputHash == ""
> +  SSL_CERT_FILE = if (hash_.outputHash == "" || hash_.outputHash == lib.fakeSha256 || hash_.outputHash == lib.fakeSha512 || hash_.outpuHash == lib.fakeHash)

```suggestion
  SSL_CERT_FILE = if (hash_.outputHash == "" || hash_.outputHash == lib.fakeSha256 || hash_.outputHash == lib.fakeSha512 || hash_.outputHash == lib.fakeHash)
```
