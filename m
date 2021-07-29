From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: init at unstable-2021-07-30
Date: Thu, 29 Jul 2021 11:57:17 +0000
Message-ID: <131708.rc679083531@nixpkgs.nixlore.dev>
In-Reply-To: <131708.rc678260971@nixpkgs.nixlore.dev>
References: <131708@nixpkgs.nixlore.dev> <131708.rc678260971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131708#discussion_r679083531
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Compiler for the C3 language";
> +    homepage = "https://github.com/c3lang/c3c";
> +    license = licenses.lgpl3Only;
> +    maintainers = with maintainers; [ luc65r ];
> +    platforms = platforms.all;

There's only this but it doesn't affect whether or not the build completes

```
- test_suite/assert/global_static_assert_not_constant.c3: Failed.
Error (-6): *** stack smashing detected ***: terminated
qemu: uncaught target signal 6 (Aborted) - core dumped
```
so lets remove that for now
