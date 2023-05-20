From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.11.1 -> 1.12.4
Date: Sat, 20 May 2023 01:06:05 +0000
Message-ID: <232340.c1555406020@nixpkgs.nixlore.dev>
In-Reply-To: <232340@nixpkgs.nixlore.dev>
References: <232340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232340#issuecomment-1555406020
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   postFixup = ''
>     grep -rlF INTERFACE_INCLUDE_DIRECTORIES "$dev/lib/cmake/Poco" | while read -r f; do
>       substituteInPlace "$f" \
>         --replace "$"'{_IMPORT_PREFIX}/include' ""
>     done
>   '';
> ```
> 
> addresses it.
> 
> `pothos` itself needs an extra patch to handle the poco 1.12 API changes:
> 
> ```
>     (fetchpatch {
>       name = "poco-1.12-compat.patch";
>       url = "https://github.com/pothosware/PothosCore/commit/092d1209b0fd0aa8a1733706c994fa95e66fd017.patch";
>       hash = "sha256-bZXG8kD4+1LgDV8viZrJ/DMjg8UvW7b5keJQDXurfkA=";
>     })
> ```
> 
> from [pothosware/PothosCore#242](https://github.com/pothosware/PothosCore/pull/242)

Ohmygod thank you, I've been poring over this all week. I've added both of your patches into this PR. Again, thank you so much!
