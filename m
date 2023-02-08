From: "boeyms" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Wed, 08 Feb 2023 12:50:12 +0000
Message-ID: <211526.c1422545164@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#issuecomment-1422545164
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Some changes that don't work

If the GPRBuild default configuration has
```
   for Library_Install_Name_Option use "-Wl,-install_name,";
```
instead of the above, the install name given to a dylib when it is linked becomes `/<dylib_basename>`, e.g. `/libfoo.1.1.0.dylib`.

If `Library_Install_Name_Option` is not set at all (i.e. in neither the GPRBuild default config nor the project-specific config), the install name given to a dylib when it is linked is the absolute path to the dylib at the time (i.e. the build-time location, not the future install location).

### An alternative that might work, but that currently seems inadvisable

We could try to modify GPRBuild's default config to make GPRBuild generate install names with absolute paths, but this looks like it would not be clean, and certainly not suitable for upstream.

- We need to be able to specify a runtime variable substitution to be able to have something like
  ```
     for Library_Install_Name_Option use "-Wl,-install_name,${dylib_dir}";
  ```
  in GPRBuild config files.
- Since none of the predefined variables do what we need, we would have to use a [custom GPRBuild config variable](https://docs.adacore.com/gprbuild-docs/html/gprbuild_ug/companion_tools.html#gprconfig-variable-substitution), and those are:
  - definable only on _compiler definitions_, so we would need to add something like
    ```xml
    <variable name="dylib_dir">
      <external>echo ${out}/lib</external>
    </variable>
    ```
    to the definition for _each compiler_ used by _any Nix package_ built with GPRBuild; and
  - when referred to outside a compiler definition, scoped _per source code language_, so we would have to have an Ada copy of the config using `${dylib_dir(Ada)}`, a C copy using `${dylib_dir(C)}`, and so on for any other language used in a Nix package built with GPRBuild.

We could try to teach some combination of GPRBuild and/or GPRInstall to do what we need in a cleaner way, but it appears me that that would require a non-trivial extension to what they currently support.
