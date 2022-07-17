From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update bottles to 2022.7.14-brescia-1
Date: Sun, 17 Jul 2022 04:22:17 +0000
Message-ID: <181501.c1186394364@nixpkgs.nixlore.dev>
In-Reply-To: <181501@nixpkgs.nixlore.dev>
References: <181501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181501#issuecomment-1186394364
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess a update script is needed for this case :disappointed: 

##### For [r.ryantm.com/log/bottles/2022-07-05.log](https://r.ryantm.com/log/bottles/2022-07-05.log) and [r.ryantm.com/log/github/bottles/2022-07-11.log](https://r.ryantm.com/log/github/bottles/2022-07-11.log)

Since the package is using `buildPythonApplication`, it **HAS** a fallback update script [`update-python-libraries`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py), so nixpkgs-update is no longer trying to figure out the latest version itself but just run the script.

However seems like [packaging](https://github.com/pypa/packaging) cannot handle the version `2022.5.28-trento-3`, so it will fail at

https://github.com/NixOS/nixpkgs/blob/8d78af079998a0dcb47b277da307ec963636cf26/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py#L137

You may just try

```py
#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p python3Packages.packaging
from packaging.version import Version
version = Version("2022.5.28-trento-3")
```

##### For [r.ryantm.com/log/bottles/2022-07-07.log](https://r.ryantm.com/log/bottles/2022-07-07.log)

```
2022-07-07T08:51:48 bottles 2022.5.28-trento-3 -> 2022.6.14 https://repology.org/metapackage/bottles/versions
```

Repology gets software latest version from various Linux distributions that ships this app, so since AUR and OpenMandriva have 2022.6.14 (no suffix) the latest version is 2022.6.14. Looks like there is also an related report in https://repology.org/project/bottles/report. Note that nixpkgs-update does not really tries to bump package in this way because it has an fallback update script.
