From: "tmward" <tmward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed build when installing Nix package manager from source
Date: Tue, 23 Mar 2021 18:00:59 +0000
Message-ID: <117389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117389
X-GitHub-Login: tmward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to install Nix package manager from source. I have installed all the listed [prerequisites](https://nixos.org/manual/nix/stable/#sec-prerequisites-source). I have tried with different compiler versions (I built gcc 10.2 from source since the provided gcc 9.2 on the cluster was having an error), but each one still produces the same error.

**To Reproduce**
Steps to reproduce the behavior:
1. `wget https://nixos.org/releases/nix/nix-2.3.10/nix-2.3.10.tar.xz`
2. `tar xf nix-2.3.10.tar.xz`
3. `cd nix-2.3.10`
4. `./configure --prefix=$HOME/nix`
5. `make`

which outputs (just the last tail of the output):

``` 
CXX    src/libutil/util.o
src/libutil/util.cc: In function 'void nix::_interrupted()':
src/libutil/util.cc:1182:35: warning: 'bool std::uncaught_exception()' is deprecated [-Wdeprecated-declarations]
 1182 |     if (!interruptThrown && !std::uncaught_exception()) {
      |                                   ^~~~~~~~~~~~~~~~~~
In file included from src/libutil/lazy.hh:1,
                 from src/libutil/util.cc:1:
/n/home03/tmw28/local/include/c++/10.2.0/exception:106:8: note: declared here
  106 |   bool uncaught_exception() _GLIBCXX_USE_NOEXCEPT __attribute__ ((__pure__));
      |        ^~~~~~~~~~~~~~~~~~
src/libutil/util.cc:1182:54: warning: 'bool std::uncaught_exception()' is deprecated [-Wdeprecated-declarations]
 1182 |     if (!interruptThrown && !std::uncaught_exception()) {
      |                                                      ^
In file included from src/libutil/lazy.hh:1,
                 from src/libutil/util.cc:1:
/n/home03/tmw28/local/include/c++/10.2.0/exception:106:8: note: declared here
  106 |   bool uncaught_exception() _GLIBCXX_USE_NOEXCEPT __attribute__ ((__pure__));
      |        ^~~~~~~~~~~~~~~~~~
  CXX    src/libutil/xml-writer.o
  LD     src/libutil/libnixutil.so
g++: error: unrecognized command-line option '-R'
g++: error: unrecognized command-line option '-R'
make: *** [mk/lib.mk:104: src/libutil/libnixutil.so] Error 1
```

Full `config.log` is attached:

[config.log](https://github.com/NixOS/nixpkgs/files/6191835/config.log)

I also recorded the entire build with `script(1)` which is attached as `nix_build_log.txt`:
[nix_build_log.txt](https://github.com/NixOS/nixpkgs/files/6191837/nix_build_log.txt)

**Expected behavior**
Successful build

**Additional context**
I am installing from source because I do not have root access on the cluster, so I need to change the installation prefix for Nix. The cluster software is older (CentOS 7). I tried to build Nix with the default (old versions) and a newer gcc (9.2) but this failed. So I went and installed every listed prerequisite from source to the most recent stable versions. Despite this, I still am receiving the same error ("unrecognized command-line option -R"). Please let me know if anymore information is needed. I greatly appreciate help with debugging this!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117389
