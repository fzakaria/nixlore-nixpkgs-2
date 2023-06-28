From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 28 Jun 2023 13:31:10 +0000
Message-ID: <239969.rc1245217282@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244919121@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244919121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1245217282
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,140 @@
> [...]
> +    echo "Running meson setup"
> +    mkdir -p build
> +    meson setup \
> +      --cross-file=${crossFile} \
> +      -Dblas=${blasName} \
> +      -Dlapack=${lapackName} \
> +      build
> +  '';

> AFAIK, the conclusion of the conversation with the upstream so far has been, that they would rather support invoking `meson setup` only once and only indirectly, by `meson-python`

Indeed you are correct - that's what https://github.com/mesonbuild/meson-python/pull/167 did and now the docs of `meson-python` recommend that as well: https://meson-python.readthedocs.io/en/latest/how-to-guides/config-settings.html .

That would have been ideal, but it requires pip with version > 23.0.1, because we need to pass multiple arguments to `meson setup` via `setup-args`... I tried to update pip to `23.1.2` and I encountered the following error:

```
Sourcing pip-install-hook
Sourcing setuptools-build-hook
Using setuptoolsShellHook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/cri5ijr2ijk5yzm1ryxybpav8l9jvx0q-wheel-0.38.4-source
unpacking source archive /nix/store/p3c7p5a04dp0pv5j98609zivi3j0m9sq-pip-23.1.2-source
unpacking source archive /nix/store/7njyk8zhdknndzjqqb4ydp216lipjnvb-setuptools-67.4.0-sdist.tar.gz
source root is .
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Building setuptools wheel...
/build/setuptools /build
Processing /build/setuptools
  Preparing metadata (pyproject.toml) ... error
  error: subprocess-exited-with-error
  
  x Preparing metadata (pyproject.toml) did not run successfully.
  | exit code: 1
   -> [23 lines of output]
      running dist_info
      creating /build/pip-modern-metadata-jvls7jhm/setuptools.egg-info
      writing /build/pip-modern-metadata-jvls7jhm/setuptools.egg-info/PKG-INFO
      writing dependency_links to /build/pip-modern-metadata-jvls7jhm/setuptools.egg-info/dependency_links.txt
      writing entry points to /build/pip-modern-metadata-jvls7jhm/setuptools.egg-info/entry_points.txt
      writing requirements to /build/pip-modern-metadata-jvls7jhm/setuptools.egg-info/requires.txt
      writing top-level names to /build/pip-modern-metadata-jvls7jhm/setuptools.egg-info/top_level.txt
      writing manifest file '/build/pip-modern-metadata-jvls7jhm/setuptools.egg-info/SOURCES.txt'
      reading manifest file '/build/pip-modern-metadata-jvls7jhm/setuptools.egg-info/SOURCES.txt'
      reading manifest template 'MANIFEST.in'
      warning: no files found matching '*.exe' under directory 'setuptools'
      warning: no files found matching '*.py' under directory 'tests'
      warning: no files found matching '*.txt' under directory 'docs'
      warning: no files found matching '*.conf' under directory 'docs'
      warning: no files found matching '*.css' under directory 'docs'
      warning: no files found matching '*.css_t' under directory 'docs'
      warning: no files found matching 'Makefile' under directory 'docs'
      warning: no files found matching 'indexsidebar.html' under directory 'docs'
      warning: no files found matching 'msvc-build-launcher.cmd'
      adding license file 'LICENSE'
      writing manifest file '/build/pip-modern-metadata-jvls7jhm/setuptools.egg-info/SOURCES.txt'
      creating '/build/pip-modern-metadata-jvls7jhm/setuptools-67.4.0.post0.dist-info'
      error: invalid command 'bdist_wheel'
      [end of output]
  
  note: This error originates from a subprocess, and is likely not a problem with pip.
error: metadata-generation-failed

x Encountered error while generating package metadata.
 -> See above for output.

note: This is an issue with the package mentioned above, not pip.
hint: See above for details.

```

Any ideas @FRidh ? I'm considering keeping things as they are for the near future (with a proper comment), if that pip update will be too hard.
