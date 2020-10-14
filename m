From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sozu: 0.11.46 -> 0.11.50; fix Darwin build
Date: Wed, 14 Oct 2020 06:21:52 +0000
Message-ID: <100290.rc504428314@nixpkgs.nixlore.dev>
In-Reply-To: <100290.patch.de694b3a14dc@nixpkgs.nixlore.dev>
References: <100290@nixpkgs.nixlore.dev> <100290.patch.de694b3a14dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100290#discussion_r504428314
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
> @@ -1,22 +1,26 @@
> [...]
> -    };
> +  buildInputs =
> +    stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "Open Source HTTP Reverse Proxy built in Rust for Immutable Infrastructures";
> +    homepage = "https://sozu.io";

```suggestion
    homepage = "https://www.sozu.io";
```
```sh
$ curl https://sozu.io/
curl: (7) Failed to connect to sozu.io port 443: Connection refused
```
