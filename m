From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Tue, 19 Sep 2023 02:42:32 +0000
Message-ID: <255738.rc1329501000@nixpkgs.nixlore.dev>
In-Reply-To: <255738.rc1328374708@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev> <255738.rc1328374708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#discussion_r1329501000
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

Added an entry to postPatch to fix the failing test error. 
```
-- Testing: 52 tests, 8 workers --
PASS: OutputCheck :: check-next-first.smt2 (1 of 52)
PASS: OutputCheck :: check-not.smt2 (2 of 52)
PASS: OutputCheck :: cmdline_options/custom_check_prefix.smt2 (3 of 52)
...

PASS: OutputCheck :: invalid-regex-syntax.smt2 (27 of 52)
...

Testing Time: 0.47s
  Passed: 52
```
