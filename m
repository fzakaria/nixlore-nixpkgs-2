From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: 2.4.0 -> 2.5.0
Date: Fri, 23 Sep 2022 06:45:09 +0000
Message-ID: <187808.c1255850924@nixpkgs.nixlore.dev>
In-Reply-To: <187808@nixpkgs.nixlore.dev>
References: <187808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187808#issuecomment-1255850924
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 34dbaede64a094d59b04a8e76f366f4da4f396c `openjpeg: 2.4.0 -> 2.5.0` broke `poppler` in `staging`:

```
$ nix build -f. -L poppler
...
poppler-glib> -- Configuring done
poppler-glib> CMake Error in CMakeLists.txt:
poppler-glib>   Imported target "openjp2" includes non-existent path
poppler-glib>     "/nix/store/r74nd1znbb1vd061zj8d6g9yz56hnjw9-openjpeg-2.5.0/include/openjpeg-2.5"
poppler-glib>   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
poppler-glib>   * The path was deleted, renamed, or moved to another location.
poppler-glib>   * An install or uninstall procedure did not complete successfully.
poppler-glib>   * The installation package was faulty and references files it does not
poppler-glib>   provide.
```
