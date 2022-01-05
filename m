From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glew: switch to use cmake
Date: Wed, 05 Jan 2022 04:26:33 +0000
Message-ID: <153548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153548
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done
```
# diff -r before after        
Binary files before/lib/libGLEW.2.2.0.dylib and after/lib/libGLEW.2.2.0.dylib differ
Binary files before/lib/libGLEW.2.2.dylib and after/lib/libGLEW.2.2.dylib differ
Binary files before/lib/libGLEW.dylib and after/lib/libGLEW.dylib differ
# diff -r before-bin after-bin
Binary files before-bin/bin/glewinfo and after-bin/bin/glewinfo differ
Binary files before-bin/bin/visualinfo and after-bin/bin/visualinfo differ
# diff -r before-dev after-dev
Only in after-dev/lib: cmake
diff -r before-dev/lib/pkgconfig/glew.pc after-dev/lib/pkgconfig/glew.pc
1c1
< prefix=/usr
---
> prefix=/nix/store/bm2g9z8qi26v13yv2vdnainbfqs6i59f-glew-2.2.0
3,4c3,4
< libdir=/nix/store/w4qb7wjvwn4wah62f1fm6jqc4x1k2g3z-glew-2.2.0/lib
< includedir=/nix/store/sxijhm2vq7ky7i12v9w5kj5sjn1ihk29-glew-2.2.0-dev/include
---
> libdir=/nix/store/bm2g9z8qi26v13yv2vdnainbfqs6i59f-glew-2.2.0/lib
> includedir=/nix/store/2y6cbcm3jakgpr5sp9yjkkqas8jhpq5h-glew-2.2.0-dev/include
10c10
< Libs: -L${libdir} -lGLEW -framework OpenGL
---
> Libs: -L${libdir} -lGLEW 
diff -r before-dev/nix-support/propagated-build-inputs after-dev/nix-support/propagated-build-inputs
1c1
< /nix/store/vg7w9afix2mrp01drhzs26056zfnng4y-apple-framework-OpenGL  /nix/store/gr7d0q8zjnkqx7pyw9f798fp06s1xliy-glew-2.2.0-bin /nix/store/w4qb7wjvwn4wah62f1fm6jqc4x1k2g3z-glew-2.2.0
\ No newline at end of file
---
> /nix/store/vg7w9afix2mrp01drhzs26056zfnng4y-apple-framework-OpenGL  /nix/store/94dqn2rm712aghmmr7makhn33xy3ycjq-glew-2.2.0-bin /nix/store/bm2g9z8qi26v13yv2vdnainbfqs6i59f-glew-2.2.0
\ No newline at end of file
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153548
base-commit: 0a19fe8310099fe1857e1be505df7db97da9d035
