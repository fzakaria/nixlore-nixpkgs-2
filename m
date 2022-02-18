From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn: init cudnn_8_3 at 8.3.0
Date: Fri, 18 Feb 2022 21:03:16 +0000
Message-ID: <158218.c1045187147@nixpkgs.nixlore.dev>
In-Reply-To: <158218@nixpkgs.nixlore.dev>
References: <158218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158218#issuecomment-1045187147
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting some errors like
```
Could not load library libcudnn_ops_infer.so.8. Error: libcublas.so.11: cannot open shared object file: No such file or directory
Please make sure libcudnn_ops_infer.so.8 is in your library path!
Aborted (core dumped)
```
when trying to use `jaxlib-bin` which depends on `cudnn`. Turns out that we need to patch the cudnn RPATH's since some of the cuDNN .so files depend on things in cudatoolkit. I believe this was an oversight in versions past, or that the behavior changed in cuDNN 8.3. In any case, I fixed it in https://github.com/NixOS/nixpkgs/pull/158218/commits/ff869d8bca3ccb3ffb18ce0aab71dfb8a2065ff1.
