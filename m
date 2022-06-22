From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openalSoft: broken pkgconfig file
Date: Wed, 22 Jun 2022 12:36:36 +0000
Message-ID: <178570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178570
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

the pkgconfig file is invalid

### Steps To Reproduce
```
$ nix-build -A openalSoft
[...]
$ cat result/lib/pkgconfig/openal.pc 
prefix=/nix/store/1p2xn8rigpx45vm7jl7hdipyx4b4vymr-openal-soft-1.22.0
exec_prefix=${prefix}
libdir=${exec_prefix}//nix/store/1p2xn8rigpx45vm7jl7hdipyx4b4vymr-openal-soft-1.22.0/lib
includedir=${prefix}//nix/store/1p2xn8rigpx45vm7jl7hdipyx4b4vymr-openal-soft-1.22.0/include

Name: OpenAL
Description: OpenAL is a cross-platform 3D audio API
Requires: 
Version: 1.22.0
Libs: -L${libdir} -lopenal 
Libs.private:
Cflags: -I${includedir} -I${includedir}/AL
```
Note the extra `${prefix}/` and `${exec_prefix}/`

### Expected behavior

A valid pkgconfig file

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

While trying to build a package that depends on openal I got
```
CMake Error in CMakeLists.txt:
  Imported target "PkgConfig::OPENAL" includes non-existent path                                                                        
                                                                                                                                        
    "/nix/store/1p2xn8rigpx45vm7jl7hdipyx4b4vymr-openal-soft-1.22.0//nix/store/1p2xn8rigpx45vm7jl7hdipyx4b4vymr-openal-soft-1.22.0/include"                                                                                                                                     
                                                                                                                                        
  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:                                                                      
                                                                                                                                        
  * The path was deleted, renamed, or moved to another location.                                                                        
                                                                                                                                        
  * An install or uninstall procedure did not complete successfully.                                                                    
                                                                                                                                        
  * The installation package was faulty and references files it does not                                                                
  provide.                                                                                                                              
```
### Notify maintainers

@ftrvxmtrx @fufexan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.46, NixOS, 22.05 (Quokka), 22.05.908.a119e218ad2`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178570
