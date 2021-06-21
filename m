From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikidpad: init wikidpad-master-2019-07-31
Date: Mon, 21 Jun 2021 22:28:48 +0000
Message-ID: <127724.c865386124@nixpkgs.nixlore.dev>
In-Reply-To: <127724@nixpkgs.nixlore.dev>
References: <127724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127724#issuecomment-865386124
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, it's not useful to try using the standard Python infrastructure here;
The python infrastructure documentation says the following:
```
The buildPythonPackage mainly does four things:
- In the buildPhase, it calls ${python.interpreter} setup.py bdist_wheel to build a wheel binary zipfile.
- In the installPhase, it installs the wheel file using pip install *.whl.
- In the postFixup phase, the wrapPythonPrograms bash function is called to wrap all programs in the $out/bin/* directory to include $PATH environment variable and add dependent libraries to script's sys.path.
- In the installCheck phase, ${python.interpreter} setup.py test is ran.
```

I don't know my way around setuptools, but AFAICT from looking at `setup.py --help`,
the setup.py cannot build a wheel, doesn't have an install phase, and isn't set up to run pytest.

It would be nice if someone can confirm this for me.
