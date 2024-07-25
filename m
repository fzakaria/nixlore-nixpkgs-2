From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 25 Jul 2024 09:25:03 +0000
Message-ID: <234651.rc1691132886@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1691132886
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,184 @@
> [...]
> +    preferLocalBuild
> +    allowSubstitute
> +    ;
> +  passthru = {
> +    specialArg = lib.throwIf (args?specialArg)
> +      "mkLocalDerivation: Expect specialArg under passthru."
> +      (_: false);
> +  } // passthru;

```suggestion
  } // args.passthru or { };
```
