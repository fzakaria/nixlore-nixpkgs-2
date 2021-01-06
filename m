From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] pythonPackages.google*: Cleanups, updates, fix dependencies
Date: Wed, 06 Jan 2021 22:21:41 +0000
Message-ID: <108536.rc552993858@nixpkgs.nixlore.dev>
In-Reply-To: <108536.patch.ac391fdc0bad@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev> <108536.patch.ac391fdc0bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536#discussion_r552993858
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-texttospeech/default.nix b/pkgs/development/python-modules/google-cloud-texttospeech/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "test_synthesize_speech"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "google.cloud.texttospeach"
> +    "google.cloud.texttospeach_v1"
> +    "google.cloud.texttospeach_v1beta1"
> +  ];

```
builder for '/nix/store/k3pym2mfc5r3kcg5fs5s939m5d6hh681-python3.7-google-cloud-texttospeech-2.2.0.drv' failed with exit code 1; last 10 log lines:
  Check whether the following modules can be imported: google.cloud.texttospeach google.cloud.texttospeach_v1 google.cloud.texttospeach_v1beta1
  Traceback (most recent call last):
    File "<string>", line 1, in <module>
    File "<string>", line 1, in <lambda>
    File "/nix/store/1gc1cmg1r73629qrd7995yghq71qqar1-python3-3.7.9/lib/python3.7/importlib/__init__.py", line 127, in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
    File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
    File "<frozen importlib._bootstrap>", line 983, in _find_and_load
    File "<frozen importlib._bootstrap>", line 965, in _find_and_load_unlocked
  ModuleNotFoundError: No module named 'google.cloud.texttospeach'
```
