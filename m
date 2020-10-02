From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetpan: 1.9.3 -> 1.9.4
Date: Fri, 02 Oct 2020 06:26:51 +0000
Message-ID: <99332.rc498635854@nixpkgs.nixlore.dev>
In-Reply-To: <99332.patch.a38b1c698b91@nixpkgs.nixlore.dev>
References: <99332@nixpkgs.nixlore.dev> <99332.patch.a38b1c698b91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99332#discussion_r498635854
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libetpan/default.nix b/pkgs/development/libraries/libetpan/default.nix
> @@ -1,31 +1,29 @@
> [...]
>      repo = "libetpan";
>      rev = version;
> -    sha256 = "19g4qskg71jv7sxfxsdkjmrxk9mk5kf9b6fhw06g6wvm3205n95f";
> +    sha256 = "0g7an003simfdn7ihg9yjv7hl2czsmjsndjrp39i7cad8icixscn";
>    };
>  
> -  nativeBuildInputs = [ libtool autoconf automake ];
> +  nativeBuildInputs = [ autoconf automake libtool pkg-config ];

Did you check if

```
nativeBuildInputs = [ autoreconfHook pkg-config ];
```

works, removing the `configureScript` line below?
