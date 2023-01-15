From: "Sebastiaan-Alvarez-Rodriguez" <Sebastiaan-Alvarez-Rodriguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Django nonefield
Date: Sun, 15 Jan 2023 00:28:41 +0000
Message-ID: <210794.c1382983850@nixpkgs.nixlore.dev>
In-Reply-To: <210794@nixpkgs.nixlore.dev>
References: <210794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210794#issuecomment-1382983850
X-GitHub-Login: Sebastiaan-Alvarez-Rodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building on my own machine:
```bash
nix-build -A python310Packages.django-nonefield --check
```
I get the following output:
```
these 3 derivations will be built:
  /nix/store/j6797ys2xg7h8332z94w2zrxiq0kssxx-django-nonefield-0.4.tar.gz.drv
  /nix/store/kfgkn1smbbxwrv9z931ba9yyhpywd1w5-python3.10-django-nine-0.2.7.drv
  /nix/store/qa6r2hhigxmd1d4sfccc18l1r0sygh0x-python3.10-django-nonefield-0.4.drv
error: some outputs of '/nix/store/qa6r2hhigxmd1d4sfccc18l1r0sygh0x-python3.10-django-nonefield-0.4.drv' are not valid, so checking is not possible
```

When not only checking but actual building, I get:
```
adding 'django_nine-0.2.7.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/django-nine-0.2.7/dist /build/django-nine-0.2.7

trying https://files.pythonhosted.org/packages/source/d/django-nonefield/django-nonefield-0.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
Processing ./django_nine-0.2.7-py2.py3-none-any.whl
Requirement already satisfied: Django in /nix/store/0ras84lqjlslj3r0si5rl12f1zh16pzv-python3.10-django-3.2.16/lib/python3.10/site-packages (from django-nine==0.2.7) (3.2.16)
ERROR: Could not find a version that satisfies the requirement packaging (from django-nine) (from versions: none)
ERROR: No matching distribution found for packaging
```

Is this a quirck from my environment?
