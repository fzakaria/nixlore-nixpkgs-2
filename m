From: "innat-asj" <innat-asj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compilation from x86_64 to arm64
Date: Wed, 16 Aug 2023 18:57:11 +0000
Message-ID: <249593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249593
X-GitHub-Login: innat-asj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeking for some tools and encounter this packages (nixpkgs) from this [comment](https://github.com/pypa/setuptools/issues/2679#issuecomment-881891719). Apologies if it is not aligned with the issue protocol. 

**Target**

I have some python scripts and using Cython I can obfuscate them. I am using Windows (WSL) with x86_64 arch. The obfuscated compiled (`.so`) will be run on Jeston TX2 (an aarch64 arch) device. Now using standard setup tools, I have faced several issues while trying to cross compilation. 

Installing cross-compiler toolchain.

```bash
sudo apt update
sudo apt install gcc-arm-linux-gnueabihf g++-arm-linux-gnueabihf
sudo apt install g++-aarch64-linux-gnu
```

```python
# main.py
from distutils.core import setup
from distutils.extension import Extension                       
from Cython.Distutils import build_ext  

ext_modules = [
    Extension(
        "main",  
        ["main.py"],
    )
]
setup(
    name = 'Excavator Detection',
    cmdclass = {'build_ext': build_ext},                     
    ext_modules = ext_modules,
    extra_compile_args=['-march=armv8-a', '-mcpu=cortex-a57']
)
```
```bash
# bash.sh
export CC=aarch64-linux-gnu-gcc
export CXX=aarch64-linux-gnu-g++
python setup.py build_ext --inplace
```

It doesn't work.  There are also semantic level issue with setup tools in this case, [such as](https://github.com/cython/cython/issues/5009).

Now, I was wondering if I can solve this using nixpkgs. 
Sorry I didn't dig enough about nixpkgs and its doc. However any suggestion would be highly appreciated. thnx.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249593
