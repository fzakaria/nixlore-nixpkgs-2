From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA compiler fails when including CPU vector intrinsic headers
Date: Thu, 17 Dec 2020 04:19:55 +0000
Message-ID: <103415.c747194796@nixpkgs.nixlore.dev>
In-Reply-To: <103415@nixpkgs.nixlore.dev>
References: <103415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103415#issuecomment-747194796
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok some more info on this. This is caused by the fix for https://gcc.gnu.org/bugzilla/show_bug.cgi?id=76731, which I believe happened during GCC 7 development and was subsequently backported to 5.x and 6.x. But unfortunately the old type signatures are embedded in the cuda toolkit so it causes errors.
```
$ nix-build '<nixpkgs>' -A cudatoolkit_9_0
$ grep -r __builtin_ia32_scatterdiv2di result/ 
Binary file result/nvvm/bin/cicc matches
Binary file result/lib/libnvrtc.so.9.0.176 matches
Binary file result/bin/cudafe++ matches
Binary file result/bin/cudafe matches
```
So I think we would have to know ahead of time which type signature the cuda toolkit is using, so we can use an old release of GCC if needed.

Or alternatively we can try to patch the headers as described [here](https://github.com/tensorflow/tensorflow/issues/10220#issuecomment-352110064), but hopefully in a less hacky way lol
