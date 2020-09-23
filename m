From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 8.2p1 -> 8.3p1
Date: Wed, 23 Sep 2020 22:14:39 +0000
Message-ID: <90264.rc493925538@nixpkgs.nixlore.dev>
In-Reply-To: <90264.patch.21b8ea32abb6@nixpkgs.nixlore.dev>
References: <90264@nixpkgs.nixlore.dev> <90264.patch.21b8ea32abb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90264#discussion_r493925538
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -1,38 +1,48 @@
> [...]
> +  inherit version;
>  
>    src = if hpnSupport then
>        fetchurl {
> -        url = "https://github.com/rapier1/openssh-portable/archive/hpn-KitchenSink-8_1_P1.tar.gz";
> -        sha256 = "1xiv28df9c15h44fv1i93fq8rvkyapjj9vj985ndnw3xk1nvqjyd";
> +        url = "https://github.com/rapier1/openssh-portable/archive/hpn-KitchenSink-${replaceStrings [ "." "p" ] [ "_" "_P" ] version}.tar.gz";
> +        sha256 = "0lwr7xzhy8m4y0vzi1a78ddhag3qp6cba0c37mnhivbhb67dkywp";

@prusnak I do not get this hash. `nix-shell -p openssh_hpn`:

```
hash mismatch in fixed-output derivation '/nix/store/sahn2avwhlw8j2y47xbg29iicbr45p3c-hpn-KitchenSink-8_3_P1.tar.gz':
  wanted: sha256:0lwr7xzhy8m4y0vzi1a78ddhag3qp6cba0c37mnhivbhb67dkywp
  got:    sha256:1ssdwgdxnvjwigisqi8c053znps5a4jf7bzsi99y0xyfzbw0x55k
```

Do you still have the file with that hash on your side, so we could diff it?
