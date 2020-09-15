From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Tue, 15 Sep 2020 11:56:03 +0000
Message-ID: <95824.c692666729@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-692666729
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put libcuda.so.1 in /run/opengl-driver/lib:

```
$ ls -l /run/opengl-driver/lib/
total 0
lrwxrwxrwx. 1 root root 19 11 sep 09.36 libcuda.so.1 -> /lib64/libcuda.so.1
```
and it appears that the library can be loaded, but then it fails with:
```
Internal: CUDA runtime implicit initialization on GPU:0 failed. Status: unknown error
```
Am I forgetting something in /run/opengl-driver?
Perhaps I forgot some links in /run

Edit: also, I did not override the cudatoolkit version.
