From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Sat, 25 Dec 2021 00:19:13 +0000
Message-ID: <149731.rc775091850@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r775091850
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,332 @@
> [...]
> +    parser = argparse.ArgumentParser(
> +        prog="auto-patchelf",
> +        description='auto-patchelf tries as hard as possible to patch the'
> +                    ' provided binary files by looking for compatible'
> +                    'libraries in the provided paths.')
> +    parser.add_argument(
> +        "--ignore-missing",
> +        dest="ignoreMissing",

Btw. you don't need those, since `argparse` by default will generate PEP-8 compatible attributes. In this case you'll get `ignore_missing`.
