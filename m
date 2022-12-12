From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.1.0 -> 9.1.1
Date: Mon, 12 Dec 2022 11:46:47 +0000
Message-ID: <204148.c1346336439@nixpkgs.nixlore.dev>
In-Reply-To: <204148@nixpkgs.nixlore.dev>
References: <204148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204148#issuecomment-1346336439
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, except
> 
> ```
> -    rev = version;
> +    rev = finalAttrs.version;
> ```
> 
> this is unnecessary.

Without `rev = finalAttrs.version;` build fails on 

```
error: undefined variable 'version'

           23|     repo = "PROJ";
           24|     rev = version;
             |           ^
           25|     hash = "sha256-yw7eSm64qFFt9egJWKVyVo0e7xQRSmfUY7pk6Cwvwdk=";
```

so it looks like it must be there.
