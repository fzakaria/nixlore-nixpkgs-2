From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: Enable optional features
Date: Wed, 09 Mar 2022 15:06:55 +0000
Message-ID: <163168.rc822748379@nixpkgs.nixlore.dev>
In-Reply-To: <163168.patch.90124307e765@nixpkgs.nixlore.dev>
References: <163168@nixpkgs.nixlore.dev> <163168.patch.90124307e765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163168#discussion_r822748379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-rust/default.nix b/pkgs/tools/networking/shadowsocks-rust/default.nix
> @@ -17,6 +17,10 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = lib.optionals stdenv.isDarwin [ CoreServices libiconv ];
>  
> +  cargoBuildFlags = [
> +    "--features=aead-cipher-extra,local-dns,local-http-native-tls,local-redir,local-tun,stream-cipher"

```suggestion
    "--features=aead-cipher-extra,local-dns,local-http-native-tls,local-redir,local-tun"
```

> stream-cipher - Enable deprecated stream ciphers. WARN: stream ciphers are UNSAFE!
