From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Sun, 09 Jun 2024 09:27:48 +0000
Message-ID: <144170.c2156412039@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-2156412039
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this is what I do in one of my projects to get it to output correctly. Should be useful generally, but needs to be inserted into the toplevel CMakeLists so it's probably not something that can be autopatched.

From https://git.dblsaiko.net/nucom/tree/CMakeLists.txt

```cmake
# This fixes generated target file to not include wrong paths for FILE_SET
# HEADERS when CMAKE_INSTALL_INCLUDEDIR is absolute (i.e. when building with
# Nix)
cmake_path(IS_ABSOLUTE CMAKE_INSTALL_INCLUDEDIR _is_includedir_absolute)
if (_is_includedir_absolute)
    # cmake_path(RELATIVE_PATH ...) is supposed to be the replacement for this,
    # but I couldn't get it to give any reasonable results.
    file(RELATIVE_PATH CMAKE_INSTALL_INCLUDEDIR ${CMAKE_INSTALL_PREFIX} ${CMAKE_INSTALL_INCLUDEDIR})
endif ()
unset(_is_includedir_absolute)
```
