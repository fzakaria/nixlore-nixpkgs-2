From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang python bindings
Date: Sun, 05 Sep 2021 14:25:44 +0000
Message-ID: <89214.c913164454@nixpkgs.nixlore.dev>
In-Reply-To: <89214@nixpkgs.nixlore.dev>
References: <89214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89214#issuecomment-913164454
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Nix does not have global python modules by design! :slightly_smiling_face: You always have to use wrapper like **`python3.withPackages`**.

I don't quite understand your question though. What are *system headers*?

Nevertheless I've just spent a few hours playing with your attempt and the only thing missing for the new package to be usable when put to `buildPythonPackage.propagatedBuildInputs` of other packages are metadata.
I've just added a proper `pyproject.toml` and `setup.cfg` and installed the package using
```
python -m pip --no-cache-dir install --no-clean --no-deps --no-index --no-build-isolation --prefix="$python" ../bindings/python
```
which correctly generated required metadata into site-packages.
I'd like to use nixpkgs's `buildPythonPackage` or other functions though but I don't know how YET. I'll investigate further.
