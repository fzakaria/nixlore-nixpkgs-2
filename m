From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross: regression with armv7 pkgsStatic (error: C compiler cannot create executables)
Date: Wed, 03 Mar 2021 04:48:47 +0000
Message-ID: <114953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114953
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With #101606 many `pkgsCross.armv7l-hf-multiplatform.pkgsStatic.` attributes that were working stopped building.

**To Reproduce**
```
 $ env -i nix-build -A pkgsCross.armv7l-hf-multiplatform.pkgsStatic.hello
[...]
configure: error: in `/build/hello-2.10':                                                                                                    
configure: error: C compiler cannot create executables                                                                                       
See `config.log' for more details                                                                                                            
builder for '/nix/store/ik89nsfcnjwrb5vz7chwc2accp604grh-hello-2.10-armv7l-unknown-linux-musleabihf.drv' failed with exit code 77            
```

**Additional context**
Reverting 4e9dc46dea0ef8cf15c567fa863796bb23099d0b makes many thing work again.

I'm not sure what should be done here. On one hand I *assume* PIE is desired. But it definitely provably breaks things with cross-compilation.

It seems to be limited to armv7; the equivalent aarch64 builds work fine.

**Notify maintainers**
@Ericson2314 @matthewbauer as cross-compilation aficionados
@utsl42 author of the change

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114953
