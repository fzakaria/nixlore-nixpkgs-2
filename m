From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geant4: 10.7.1 -> 11.0.0
Date: Mon, 13 Dec 2021 15:48:58 +0000
Message-ID: <150129.c992611837@nixpkgs.nixlore.dev>
In-Reply-To: <150129@nixpkgs.nixlore.dev>
References: <150129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150129#issuecomment-992611837
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sha256 of the main tar file seems to have changed out from under me.  So I've updated that.

> Probably need to remove something here

Investigating this, it seems like these files changed from:
```
  target_include_directories(${target_name} PRIVATE ${PYTHON_INCLUDE_DIRS})
  target_link_libraries(${target_name} PRIVATE Boost::python "$<$<PLATFORM_ID:Darwin>:-undefined dynamic_lookup>")

```
to
```
  target_include_directories(${target_name} PRIVATE ${PYTHON_INCLUDE_DIRS})
  target_link_libraries(${target_name} PRIVATE Boost::python${PYTHON_VERSION_MAJOR}${PYTHON_VERSION_MINOR} "$<$<PLATFORM_ID:Darwin>:-undefined dynamic_lookup>")
```
In other words, it is now attempting to use variables to set the particular version of python.  I tried to just remove this:
```
  postPatch = ''
    # Fix for boost 1.67+
    substituteInPlace environments/g4py/CMakeLists.txt \
      --replace "REQUIRED python''${PYTHON_VERSION_MAJOR}''${PYTHON_VERSION_MINOR}" \
                "REQUIRED COMPONENTS $boost_python_lib"
    substituteInPlace environments/g4py/G4PythonHelpers.cmake \
      --replace "Boost::python''${PYTHON_VERSION_MAJOR}''${PYTHON_VERSION_MINOR}" "Boost::$boost_python_lib"
  '';
```
However, I get the same error on build.
```
-- Found PythonLibs: /nix/store/dgmp76d54xxb3bka1fph17yz7n8rfkai-python3-3.8.12/lib/libpython3.8.so (found version "3.8.12") 
CMake Warning at /nix/store/q2lj6pxd6sn75fa9pjx9x3jpgxnr6zld-cmake-3.21.2/share/cmake-3.21/Modules/FindBoost.cmake:2186 (message):
  No header defined for python3838; skipping header check (note: header-only
  libraries have no designated component)
Call Stack (most recent call first):
  environments/g4py/CMakeLists.txt:11 (find_package)


CMake Error at /nix/store/q2lj6pxd6sn75fa9pjx9x3jpgxnr6zld-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Boost (missing: python3838) (found suitable version
  "1.69.0", minimum required is "1.65")
Call Stack (most recent call first):
  /nix/store/q2lj6pxd6sn75fa9pjx9x3jpgxnr6zld-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/q2lj6pxd6sn75fa9pjx9x3jpgxnr6zld-cmake-3.21.2/share/cmake-3.21/Modules/FindBoost.cmake:2345 (find_package_handle_standard_args)
  environments/g4py/CMakeLists.txt:11 (find_package)


-- Configuring incomplete, errors occurred!
```
Any hints?
