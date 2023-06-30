From: "amy-keibler" <amy-keibler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Nexus from 3.45.0-01 to 3.52.0-01
Date: Fri, 30 Jun 2023 14:04:36 +0000
Message-ID: <228564.rc1247906052@nixpkgs.nixlore.dev>
In-Reply-To: <228564.rc1247558815@nixpkgs.nixlore.dev>
References: <228564@nixpkgs.nixlore.dev> <228564.rc1247558815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228564#discussion_r1247906052
X-GitHub-Login: amy-keibler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/repository-managers/nexus/default.nix b/pkgs/development/tools/repository-managers/nexus/default.nix
> @@ -2,11 +2,11 @@
> [...]
> -  version = "3.45.0-01";
> +  version = "3.52.0-01";
>  
>    src = fetchurl {
> -    url = "https://sonatype-download.global.ssl.fastly.net/nexus/3/nexus-${version}-unix.tar.gz";
> -    hash = "sha256-ISTORslFPgFt0kEKK17fpBXi3yAMwgm6qDnk33V2wa0=";
> +    url = "https://download.sonatype.com/nexus/3/nexus-${version}-unix.tar.gz";
> +    sha256 = "19gk79mjfhalsnr7hd20z4pzxbfx0jwchna0ih4da1nn5sxncxzq";

Edit: not sure what I was doing wrong originally, but following the `cat FILENAME.js | openssl dgst -sha384 -binary | openssl base64 -A` from the [MDN page on SRI hashes](https://developer.mozilla.org/en-US/docs/Web/Security/Subresource_Integrity) seems to have worked, so now that's updated.

---

~~I switched to `sha256` because I couldn't get the `hash` approach to work. My understanding is that SRI hashes are base 64 encoded hashes with a prefix, but when I tried~~

```
hash = "sha256-MTlnazc5bWpmaGFsc25yN2hkMjB6NHB6eGJmeDBqd2NobmEwaWg0ZGExbm41c3huY3h6cQ==";
```

~~I get~~

```
 nix-build -A nexus --show-trace
error: invalid SRI hash 'MTlnazc5bWpmaGFsc25yN2hkMjB6NHB6eGJmeDBqd2NobmEwaWg0ZGExbm41c3huY3h6cQ=='                 

       … while evaluating the attribute 'src' of the derivation 'nexus-3.52.0-01'

       at /home/amy/code/nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7:

          302|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          303|       name =
             |       ^
          304|         let
```

~~where the above `sha256` value works. Any ideas what I'm not doing correctly to get the SRI hash value? I also tried with just the `19gk79mjfhalsnr7hd20z4pzxbfx0jwchna0ih4da1nn5sxncxzq` value just in case and got a similar error.~~
