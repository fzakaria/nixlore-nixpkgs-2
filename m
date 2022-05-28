From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Sat, 28 May 2022 20:48:02 +0000
Message-ID: <173782.rc884177082@nixpkgs.nixlore.dev>
In-Reply-To: <173782.rc884120695@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev> <173782.rc884120695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#discussion_r884177082
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    meson
> +    ninja
> +    python3.pkgs.wrapPython
> +  ];
> +  propagatedBuildInputs = [
> +    gobject-introspection
> +    python3
> +  ];

The actual error is the following:
```
[3/5] Generating data/resources/blueprints with a custom command
Traceback (most recent call last):
  File "/nix/store/nfzjvw5bdk4lmi1591nck241i9xx10sq-blueprint-compiler-unstable-2022-05-27/lib/python3.9/site-packages/blueprintcompiler/gir.py", line 411, in __init__
    self.includes = { include["name"]: get_namespace(include["name"], include["version"]) for include in xml.get_elements("include") }
  File "/nix/store/nfzjvw5bdk4lmi1591nck241i9xx10sq-blueprint-compiler-unstable-2022-05-27/lib/python3.9/site-packages/blueprintcompiler/gir.py", line 411, in <dictcomp>
    self.includes = { include["name"]: get_namespace(include["name"], include["version"]) for include in xml.get_elements("include") }
  File "/nix/store/nfzjvw5bdk4lmi1591nck241i9xx10sq-blueprint-compiler-unstable-2022-05-27/lib/python3.9/site-packages/blueprintcompiler/gir.py", line 53, in get_namespace
    raise CompileError(f"Namespace {namespace}-{version} could not be found")
blueprintcompiler.errors.CompileError: Namespace Gio-2.0 could not be found
```
So it in fact also depends on introspection files for Glib/Gio, which are shipped with g-i.
