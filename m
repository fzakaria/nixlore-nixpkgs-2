From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Sat, 22 Jan 2022 18:51:55 +0000
Message-ID: <156188.rc790173784@nixpkgs.nixlore.dev>
In-Reply-To: <156188.patch.53a02188607e@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.patch.53a02188607e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r790173784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wtf-peewee/default.nix b/pkgs/development/python-modules/wtf-peewee/default.nix
> @@ -15,6 +16,12 @@ buildPythonPackage rec {
>      sha256 = "faa953fe3f705d4f2b48f3c1a81c5c5a6a38f9ed1378c9a830e6efc1b0fccb15";
>    };
>  
> +  patches = lib.singleton (fetchpatch {
> +    name = "fix-wtforms3.patch";
> +    url = "https://github.com/coleifer/wtf-peewee/commit/b1764f4474c73a9a2b34ae6b7db61274f5252a7f.patch";
> +    sha256 = "0maz3fm9bi8p80nk9sdb34xq55xq8ihm51y7k0m8ck9aaypvwbig";
> +  });

```suggestion
  patches = [
    (fetchpatch {
      name = "fix-wtforms3.patch";
      url = "https://github.com/coleifer/wtf-peewee/commit/b1764f4474c73a9a2b34ae6b7db61274f5252a7f.patch";
      sha256 = "0maz3fm9bi8p80nk9sdb34xq55xq8ihm51y7k0m8ck9aaypvwbig";
    })
  ];
```
