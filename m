From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Sun, 08 Nov 2020 10:00:08 +0000
Message-ID: <102613.c723554827@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-723554827
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No more `propagatedBuildInputs` at all now! The part of propagation that is needed, is now done explicitly by Python's setup hook for build-time `PYTHONPATH`, and by `wrapPython` for run-time.

> I think required is implicit in it being defined at all. pythonModules would suffice, if they weren't required, then they wouldn't be listed.

> Also, I would prefer calling it pythonPackages, as some packages such as setuptools can export many top-level modules; and our level of abstraction is a package, not individual modules.

In the Python world the following names exist:

|Project| setuptools | flit | poetry | pep 621 draft | 
|---------|----------------|----|----------|--------------------|
|name | install_requires | requires | dependencies | dependencies | 

https://www.python.org/dev/peps/pep-0621/#dependencies-optional-dependencies

We need to explicitly add Python to it. I find the names in the table bad because, except for setuptools, they don't define what type of dependencies they are. Thus, I am in favor of something like `pythonInstallDeps` or `pythonRuntimeDeps` to distinguish between build-time dependencies and (Python-specific) ~test~run-time dependencies.
