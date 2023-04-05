From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dinoscore: init at 0.4.0
Date: Wed, 05 Apr 2023 11:53:09 +0000
Message-ID: <223416.c1497358686@nixpkgs.nixlore.dev>
In-Reply-To: <223416@nixpkgs.nixlore.dev>
References: <223416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223416#issuecomment-1497358686
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get the Python part to work properly, and I'm out of ideas :/

In short:

- DiNoScore depends on some Python library via inline Python code and pyo3
- Since pyo3 makes the binary link against libpython3.so instead of calling the python binary, the usual `python3.withPackages` does not work to get the dependencies. (As I understand, `withPackages` only wraps the PATH of the binary, so it has no effect when linking against `libpython3` instead)
- Simply adding the dependency from `python3Packages` into the `buildInputs` (or `nativeBuildInputs`, does not matter for now) helps in so far that it makes the tests go through (some of the tests also require that Python library). But in the final binary, outside of the build environment, it still does not work
- To reproduce, run `dinoscore-editor`, click "Import score", and select any PDF file. It should then crash with "ModuleNotFoundError: No module named 'pikepdf'"

CC @dotlambda
