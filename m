From: "biodranik" <biodranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: allow empty hash
Date: Sun, 20 Apr 2025 13:03:24 +0000
Message-ID: <89885.rc2051719905@nixpkgs.nixlore.dev>
In-Reply-To: <89885.patch.0046802ab6d3@nixpkgs.nixlore.dev>
References: <89885@nixpkgs.nixlore.dev> <89885.patch.0046802ab6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89885#discussion_r2051719905
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -134,6 +137,10 @@ stdenvNoCC.mkDerivation {
>    # New-style output content requirements.
>    inherit (hash_) outputHashAlgo outputHash;
>  
> +  SSL_CERT_FILE = if hash_.outputHash == ""
> +                  then "${cacert}/etc/ssl/certs/ca-bundle.crt"

Should the check be explicit if cacert is null? 
The error happens unexpectedly here: https://logs.ofborg.org/?attempt_id=6c8de315-efa6-4cd8-b49a-5af6e3016788&key=nixos%2Fnixpkgs.394444
```
       … while evaluating attribute 'SSL_CERT_FILE' of derivation 'cmake-4.0.1.tar.gz'
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-core/pkgs/build-support/fetchurl/default.nix:232:5:
          231|     # needed to access the resource
          232|     SSL_CERT_FILE =
             |     ^
          233|       if
       … while evaluating a path segment
         at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-core/pkgs/build-support/fetchurl/default.nix:242:10:
          241|       then
          242|         "${cacert}/etc/ssl/certs/ca-bundle.crt"
             |          ^
          243|       else
       error: cannot coerce null to a string: null
```
