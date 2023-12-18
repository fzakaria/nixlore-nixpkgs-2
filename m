From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Mon, 18 Dec 2023 10:25:04 +0000
Message-ID: <254845.rc1429869944@nixpkgs.nixlore.dev>
In-Reply-To: <254845.patch.c037c23bda0e@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev> <254845.patch.c037c23bda0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#discussion_r1429869944
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/ssl/default.nix b/pkgs/os-specific/linux/sgx/ssl/default.nix
> @@ -1,44 +1,39 @@
> [...]
> +stdenv.mkDerivation {
>    pname = "sgx-ssl" + lib.optionalString debug "-debug";
>    version = "${sgxVersion}_${opensslVersion}";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = "intel-sgx-ssl";
>      rev = "lin_${sgxVersion}_${opensslVersion}";

They also have a [`3.0_Rev2`](https://github.com/intel/intel-sgx-ssl/tree/3.0_Rev2) version that builds against OpenSSL 3.0.

I'm not sure what the implications are for users of sgx-ssl, but given that OpenSSL 1.1 is EOL, it might be good to get rid of it here as well, if possible.

This can be another PR though.
