From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonInterpreters.pypy39_prebuilt: add darwin support
Date: Sun, 08 Jan 2023 01:00:19 +0000
Message-ID: <209598.c1374674900@nixpkgs.nixlore.dev>
In-Reply-To: <209598@nixpkgs.nixlore.dev>
References: <209598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209598#issuecomment-1374674900
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing in `x86_64-linux` (and also in `aarch64-linux` according to CI):

```
       > error: auto-patchelf could not satisfy dependency libtcl8.5.so wanted by /nix/store/sy5fvpj396nc8ac2wlwb6dgskk8vpgi9-pypy_prebuilt-7.3.11/lib_pypy/_tkinter/tklib_cffi.pypy-73.so
       > error: auto-patchelf could not satisfy dependency libtk8.5.so wanted by /nix/store/sy5fvpj396nc8ac2wlwb6dgskk8vpgi9-pypy_prebuilt-7.3.11/lib_pypy/_tkinter/tklib_cffi.pypy-73.so
       > error: auto-patchelf could not satisfy dependency libtcl8.5.so wanted by /nix/store/sy5fvpj396nc8ac2wlwb6dgskk8vpgi9-pypy_prebuilt-7.3.11/lib_pypy/_tkinter/__pycache__/_cffi__g1fd0e053x792603a.pypy-73.so
       > error: auto-patchelf could not satisfy dependency libtk8.5.so wanted by /nix/store/sy5fvpj396nc8ac2wlwb6dgskk8vpgi9-pypy_prebuilt-7.3.11/lib_pypy/_tkinter/__pycache__/_cffi__g1fd0e053x792603a.pypy-73.so
```

So they build with Tk 8.5 in Linux and Tk 8.6 in macOS? This is kinda bizarre :sweat_smile: .
