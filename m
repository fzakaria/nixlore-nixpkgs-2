From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMake generates incorrect compilation database with missing include path.
Date: Sun, 22 Nov 2020 17:29:29 +0000
Message-ID: <104622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104622
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the cmake parameter `-DCMAKE_EXPORT_COMPILE_COMMANDS=ON`, cmake should generate a compilation database consumed by clang tooling.  The compilation database should contain all necessary include paths.


### Steps to reproduce

Using boost as a dependency for illustration: `nix-shell -p cmake boost --pure`

CMakeLists.txt
```
add_executable(main main.cc)
find_package(Boost 1.56 REQUIRED COMPONENTS filesystem)
target_link_libraries(main Boost::filesystem)
```

The generated compilation database does not contain any include path:

```
[
{
  "directory": "/home/jiaming/Workspace/NixIssues/CMake/nbuild",
  "command": "/nix/store/ppfvi0cfcpdr83klw5kx6si2l260n1gh-gcc-wrapper-9.3.0/bin/g++    -o CMakeFiles/main.dir/main.o -c /home/jiaming/Workspace/NixIssues/CMake/main.cc",
  "file": "/home/jiaming/Workspace/NixIssues/CMake/main.cc"
}
]
```

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.0-28-generic, Ubuntu, 20.10 (Groovy Gorilla)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixpkgs-21.03pre251181.dd1b7e377f6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104622
