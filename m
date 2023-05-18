From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.11.1 -> 1.12.4
Date: Thu, 18 May 2023 19:58:04 +0000
Message-ID: <232340.c1553574176@nixpkgs.nixlore.dev>
In-Reply-To: <232340@nixpkgs.nixlore.dev>
References: <232340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232340#issuecomment-1553574176
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is:

```
CMake Error in src/mumble/CMakeLists.txt:
  Imported target "Poco::XML" includes non-existent path

    "/nix/store/7qrk9wmdfmm129p9y4fydr70rd59bmpk-poco-1.12.4/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

The thing about multi-output derivations is they don't always work perfectly without intervention. It's not uncommon to have to do some extra fixup work to correct references.

Notice that in the old `$dev` output, in `$dev/lib/cmake/Poco/PocoXMLTargets.cmake` it declares:

```
set_target_properties(Poco::XML PROPERTIES
  INTERFACE_COMPILE_DEFINITIONS "POCO_UNBUNDLED"
  INTERFACE_INCLUDE_DIRECTORIES "/nix/store/dzd9c6wwa27r1ak356g0bcvxjak26alh-poco-1.11.1-dev/include;/nix/store/dzd9c6wwa27r1ak356g0bcvxjak26alh-poco-1.11.1-dev/include"
  INTERFACE_LINK_LIBRARIES "Poco::Foundation;EXPAT::EXPAT"
)
```

whereas in the new one it declares

```
set_target_properties(Poco::XML PROPERTIES
  INTERFACE_COMPILE_DEFINITIONS "POCO_UNBUNDLED"
  INTERFACE_INCLUDE_DIRECTORIES "/nix/store/59jni2silzagbdyf9qqv1r1a97nrwbbj-poco-1.12.4-dev/include;${_IMPORT_PREFIX}/include"
  INTERFACE_LINK_LIBRARIES "Poco::Foundation;EXPAT::EXPAT"
)
```

where `_IMPORT_PREFIX` is

```
# The installation prefix configured by this project.
set(_IMPORT_PREFIX "/nix/store/7qrk9wmdfmm129p9y4fydr70rd59bmpk-poco-1.12.4")
```

i.e. `$out`. This is probably what's making it try to look up `$out/include`. So you could figure out what changed to cause this *or* you could resort to hacking it in e.g. a `postInstall` hook.
