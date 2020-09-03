From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black-macchiato: init at 1.3.0
Date: Thu, 03 Sep 2020 15:27:28 +0000
Message-ID: <96976.rc483066011@nixpkgs.nixlore.dev>
In-Reply-To: <96976.patch.4d7a17f844ce@nixpkgs.nixlore.dev>
References: <96976@nixpkgs.nixlore.dev> <96976.patch.4d7a17f844ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96976#discussion_r483066011
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "wbolster";
> +    repo   = pname;
> +    rev    = version;
> +    sha256 = "0lc9w50nlbmlzj44krk7kxcia202fhybbnwfh77xixlc7vb4rayl";
> +  };
> +
> +  checkInputs = [ pytestCheckHook black ];

```suggestion
  propagatedBuildInputs = [ black ];

  checkInputs = [ pytestCheckHook ];
```
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-96976-1]$ nix-shell --pure -p "with import ./nixpkgs { }; black-macchiato"

[nix-shell:/home/jon/.cache/nixpkgs-review/pr-96976-1]$ black-macchiato --help
Traceback (most recent call last):
  File "/nix/store/33fap5zfxiawb8kmpyy6harfidkdqmig-python3.8-black-macchiato-1.3.0/bin/.black-macchiato-wrapped", line 6, in <module>
    from macchiato import main
  File "/nix/store/33fap5zfxiawb8kmpyy6harfidkdqmig-python3.8-black-macchiato-1.3.0/lib/python3.8/site-packages/macchiato.py", line 8, in <module>
    import black
ModuleNotFoundError: No module named 'black'
```
