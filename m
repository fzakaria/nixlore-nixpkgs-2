From: "FrothyMarrow" <FrothyMarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Fri, 17 Nov 2023 01:34:31 +0000
Message-ID: <252838.c1815607883@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-1815607883
X-GitHub-Login: FrothyMarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jsoo1 are you getting it to work with that? No luck here:
>
> ```
> $ nix shell nixpkgs#clangStdenv nixpkgs#lldb
> $ cat <<'EOF' > foo.cpp
> #include <iostream>
> 
> int a_function() {
>     return 42;
> }
> 
> int main() {
>   std::cout << "Hello, world!" << std::endl;
>   std::cout << a_function() << std::endl;
>   return 0;
> }
> EOF
> $ clang++ -g ./foo.cpp
> $ LLDB_DEBUGSERVER_PATH=$(nix build --print-out-paths nixpkgs#lldb)/bin/lldb-server \
>     lldb \
>         -o 'break set --name a_function' \
>         -o run \
>         -o exit \
>         a.out
> (lldb) target create "a.out"
> Current executable set to '/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/tmp.O6ELMV7YHV/a.out' (arm64).
> (lldb) break set --name a_function
> Breakpoint 1: where = a.out`a_function() + 4 at foo.cpp:4:5, address = 0x000000010000303c
> (lldb) run
> error: shell expansion failed (reason: could not get support executable directory for lldb-argdumper tool). consider launching with 'process launch'.
> (lldb)
> ```
Use `nixpkgs#llvmPackages.lldb` instead of `nixpkgs#lldb`. The former one does not contain the `lib` output, so you can use an environment variable.
```
$ LLDB_DEBUGSERVER_PATH=/Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver nix run nixpkgs#llvmPackages.lldb
```
