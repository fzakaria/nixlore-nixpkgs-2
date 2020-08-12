From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake find_package cannot find files with multi-output derivations
Date: Wed, 12 Aug 2020 02:57:31 +0000
Message-ID: <95232.c672528716@nixpkgs.nixlore.dev>
In-Reply-To: <95232@nixpkgs.nixlore.dev>
References: <95232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95232#issuecomment-672528716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like in my test case (on eac5ef8aa9c0ddd948b20e83d9d7b37cd0132a81), the `_IMPORT_PREFIX` is actually set to:

```cmake
# Compute the installation prefix relative to this file.
get_filename_component(_IMPORT_PREFIX "${CMAKE_CURRENT_LIST_FILE}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
if(_IMPORT_PREFIX STREQUAL "/")
  set(_IMPORT_PREFIX "")
endif()
```

whereas I got the configs from OP containing absolute paths from master (390d38400aa7a425abef6e20c6773e2717b2fda1).

~~I do not see why it would differ between the two as they are almost the same (no change to CMake as far as I can see).~~

Edit: `exiv2` itself was modified in f1a58aba151e59c4a5c438c501663944d608011f.
