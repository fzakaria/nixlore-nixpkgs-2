From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Sat, 26 Sep 2020 19:33:10 +0000
Message-ID: <98785.rc495488082@nixpkgs.nixlore.dev>
In-Reply-To: <98785.patch.5bafcbf7c184@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev> <98785.patch.5bafcbf7c184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#discussion_r495488082
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -1,37 +1,43 @@
> [...]
> +  # live networks since those just use the WASM blob from the network chainspec.
> +  BUILD_DUMMY_WASM_BINARY = 1;
>  
> -  buildInputs = [ pkgconfig openssl openssl.dev ];
> +  # We can't run the test suite since we didn't compile the WASM runtimes.
> +  doCheck = false;
>  
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
