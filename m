From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Tue, 04 May 2021 14:22:27 +0000
Message-ID: <119942.rc625825379@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r625825379
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -148,6 +148,36 @@ The NixOS tests are available as `nixosTests` in parameters of derivations. For
>  }
>  ```
>  
> +Alternatively, you can specify other derivations as tests. You can make use of
> +the optional parameter (here: `self`) to inject the correct package without
> +relying on non-local definitions, even in the presence of `overrideAttrs`. This
> +means `(mypkg.overrideAttrs f).tests` will be as expected, as long as the

```suggestion
means `(mypkg.overrideAttrs f).passthru.tests` will be as expected, as long as the
```
