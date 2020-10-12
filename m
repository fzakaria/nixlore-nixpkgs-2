From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sozu: 0.11.46 -> 0.11.50; fix Darwin build
Date: Mon, 12 Oct 2020 13:53:53 +0000
Message-ID: <100290.rc503312275@nixpkgs.nixlore.dev>
In-Reply-To: <100290.patch.de694b3a14dc@nixpkgs.nixlore.dev>
References: <100290@nixpkgs.nixlore.dev> <100290.patch.de694b3a14dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100290#discussion_r503312275
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
> @@ -1,22 +1,26 @@
> [...]
>  
> -    meta = with stdenv.lib; {
> -        description = "Open Source HTTP Reverse Proxy built in Rust for Immutable Infrastructures";
> -        homepage = "https://sozu.io";
> -        license = licenses.agpl3;
> -        maintainers = with maintainers; [ filalex77 ];
> -    };
> +  buildInputs = stdenv.lib.optionals stdenv.isDarwin

```suggestion
  buildInputs = stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
```
