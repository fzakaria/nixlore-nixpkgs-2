From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: fix distutils patch for 1.19.0
Date: Sat, 04 Jul 2020 12:33:32 +0000
Message-ID: <92112.rc449769647@nixpkgs.nixlore.dev>
In-Reply-To: <92112.patch.bafc8e1fd535@nixpkgs.nixlore.dev>
References: <92112@nixpkgs.nixlore.dev> <92112.patch.bafc8e1fd535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92112#discussion_r449769647
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/numpy-distutils-C++.patch b/pkgs/development/python-modules/numpy/numpy-distutils-C++.patch
> @@ -26,6 +25,6 @@ index 6ed5eec..82a88b5 100644
>  +            self.spawn(self.compiler_so + cc_args + [src, '-o', obj] + deps +
>  +                       extra_postargs, display = display)
>  +
> -     except DistutilsExecError:
> -         msg = str(get_exception())
> +     except DistutilsExecError as e:

hope they don't run pylint as part of the tests because pylint doesn't like variables this short ;)

```py
except DistUtilsExecError as exc:
    raise CompileError from exc
```
