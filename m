From: "fabianhauser" <fabianhauser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 16:37:38 +0000
Message-ID: <90051.rc438262113@nixpkgs.nixlore.dev>
In-Reply-To: <90051.rc438152718@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev> <90051.rc438152718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438262113
X-GitHub-Login: fabianhauser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hamster-time-tracker/default.nix b/pkgs/applications/misc/hamster-time-tracker/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [
> +    python3Packages.setuptools
> +    wrapGAppsHook
> +    glib
> +    gobject-introspection
> +    pango
> +    gdk-pixbuf
> +    atk

When I remove those, the application throws following errors at runtime (with `strictDeps = false;`):

```
Traceback (most recent call last):
  File "/nix/store/7iqa8423digzk427jx547lpbg3ygv1fx-python3.7-pygobject-3.36.0/lib/python3.7/site-packages/gi/importer.py", line 138, in load_module
    introspection_module = get_introspection_module(namespace)
  File "/nix/store/7iqa8423digzk427jx547lpbg3ygv1fx-python3.7-pygobject-3.36.0/lib/python3.7/site-packages/gi/module.py", line 265, in get_introspection_module
    module = IntrospectionModule(namespace, version)
  File "/nix/store/7iqa8423digzk427jx547lpbg3ygv1fx-python3.7-pygobject-3.36.0/lib/python3.7/site-packages/gi/module.py", line 117, in __init__
    repository.require(namespace, version)
gi.RepositoryError: Typelib file for namespace 'Pango', version '1.0' not found

```

resp.

```
gi.RepositoryError: Typelib file for namespace 'GdkPixbuf', version '2.0' not found
```
resp.

```
gi.RepositoryError: Typelib file for namespace 'Atk', version '1.0' not found
```
