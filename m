From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_CXXSTDLIB_COMPILE missing in stdenv
Date: Sun, 24 Sep 2023 09:04:57 +0000
Message-ID: <257051.c1732525662@nixpkgs.nixlore.dev>
In-Reply-To: <257051@nixpkgs.nixlore.dev>
References: <257051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257051#issuecomment-1732525662
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently also learned that clangd is leaked unwrapped in the clang package.
Does the wrapper for clangd in clang-tools work for you?
```console
$ nix shell nixpkgs#clang-tools 
$ cat /nix/store/f6ksjvjcxi039yf62109h5xg91ybxbg6-clang-tools-14.0.6/bin/clangd
#!/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh

buildcpath() {
  local path after
  while (( $# )); do
    case $1 in
        -isystem)
            shift
            path=$path${path:+':'}$1
            ;;
        -idirafter)
            shift
            after=$after${after:+':'}$1
            ;;
    esac
    shift
  done
  echo $path${after:+':'}$after
}

export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
                                               $(</nix/store/3dbhq59c8xpkhsypksmcd2ras9ydpj0p-clang-wrapper-14.0.6/nix-support/libc-cflags)):/nix/store/3dbhq59c8xpkhsypksmcd2ras9ydpj0p-clang-wrapper-14.0.6/resource-root/include
export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
                                                                                      $(</nix/store/3dbhq59c8xpkhsypksmcd2ras9ydpj0p-clang-wrapper-14.0.6/nix-support/libcxx-cxxflags) \
                                                                                      $(</nix/store/3dbhq59c8xpkhsypksmcd2ras9ydpj0p-clang-wrapper-14.0.6/nix-support/libc-cflags)):/nix/store/3dbhq59c8xpkhsypksmcd2ras9ydpj0p-clang-wrapper-14.0.6/resource-root/include
```
This also takes care of c++ stdlib headers.
