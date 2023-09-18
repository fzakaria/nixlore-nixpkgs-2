From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Mon, 18 Sep 2023 09:18:35 +0000
Message-ID: <255738.rc1328452211@nixpkgs.nixlore.dev>
In-Reply-To: <255738.rc1328374708@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev> <255738.rc1328374708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#discussion_r1328452211
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outputcheck/package.nix b/pkgs/by-name/ou/outputcheck/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-QAlX+dmDKawnEzxtn9TToEmsA9jjzwO04l4bLM3fR/g=";
> +  };
> +
> +  postPatch = ''
> +    echo ${version} > RELEASE-VERSION
> +  '';
> +

Done. However I have 1 failing test:
```
error: builder for '/nix/store/iiwqdkpx7m4lzwlgaaks0mbkghdf2nvs-outputcheck-0.4.2.drv' failed with exit code 1;
       last 10 log lines:
       > PASS: OutputCheck :: substitutions/simple-check.smt2 (51 of 52)
       > PASS: OutputCheck :: substitutions/simple-check-lit.smt2 (52 of 52)
       > ********************
       > Failed Tests (1):
       >   OutputCheck :: invalid-regex-syntax.smt2
       >
       >
       > Testing Time: 0.48s
       >   Passed: 51
       >   Failed:  1
       For full logs, run 'nix log /nix/store/iiwqdkpx7m4lzwlgaaks0mbkghdf2nvs-outputcheck-0.4.2.drv'.
```
Tried the nix log command but not much info why the test fail. Do you know a way how to debug this? Like nix develop or something.
