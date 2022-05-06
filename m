From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Fri, 06 May 2022 17:58:40 +0000
Message-ID: <164333.c1119857554@nixpkgs.nixlore.dev>
In-Reply-To: <164333@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#issuecomment-1119857554
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela @SomeoneSerge A closer look at Mathematica' source code shows that a combination of the contents of `cudatoolkit` and `opengl-drivers` is necessary for `CUDAQ` to work. Here is an excerpt to show the needed files, along with some of their containing packages:
```
"Linux-x86-64" ->
	<|
	"nvcc" -> "nvcc"
	,
	"Libraries" -> 
		{
			"libcuda.so",                   (from opengl-drivers)
			"libcudart*.so*",               (from cudatoolkit)
			"libcufft.so*",                 (from cudatoolkit)
			"libcurand*.so*",
			"libcublasLt*.so*",
			"libcublas*.so*",
			"libcusparse*.so*"
		}
```
I am trying this now:
```
  cudaEnv = runCommand "mathematica-cuda" {} ''
    mkdir -p $out
    ${lndir}/bin/lndir ${cudatoolkit} $out
    ${lndir}/bin/lndir ${addOpenGLRunpath.driverLink} $out
  '';
```
But it gives the error `cannot access '/run/opengl-driver': No such file or directory`. Of course, the files outside `/nix/store` are unavailable while building packages.

But I see `/run/opengl-driver` is actually a symlink:
```
$ ls -l /run/opengl-driver
lrwxrwxrwx 1 root root 58 May  3 04:55 /run/opengl-driver -> /nix/store/gpxh78hmdfcla5x1glv4h5w96g6xjlga-opengl-drivers
```
What is the preferred way to retrieve the linked position of `addOpenGLRunpath.driverLink` in `/nix/store`?
