From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_silk: 4.0.1 -> 4.1.0
Date: Sat, 30 Jan 2021 23:08:52 +0000
Message-ID: <111356.rc567334087@nixpkgs.nixlore.dev>
In-Reply-To: <111356.patch.9bf2f4b89754@nixpkgs.nixlore.dev>
References: <111356@nixpkgs.nixlore.dev> <111356.patch.9bf2f4b89754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111356#discussion_r567334087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django_silk/default.nix b/pkgs/development/python-modules/django_silk/default.nix
> @@ -23,15 +25,23 @@
> [...]
>      owner = "jazzband";
>      repo = "django-silk";
>      rev = version;
> -    sha256 = "0yy9rzxvwlp2xvnw76r9hnqajlp417snam92xpb6ay0hxwslwqyb";
> +    sha256 = "1km3hmx1sir0c5gqr2p1h2938slhxp2hzf10cb80q98mas8spjkn";
>    };
> +
> +  patches = lib.optional (!pythonOlder "3.9") (fetchpatch {

```suggestion
  patches = lib.optional pythonAtLeast "3.9" (fetchpatch {
```
