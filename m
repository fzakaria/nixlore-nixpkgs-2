From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about enabling OpenCL for Intel GPUs
Date: Tue, 11 Aug 2020 11:25:10 +0000
Message-ID: <95086.c671888693@nixpkgs.nixlore.dev>
In-Reply-To: <95086@nixpkgs.nixlore.dev>
References: <95086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95086#issuecomment-671888693
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also poking a bit in the dark now. I have an 8th generation Intel NUC, but currently without storage, so I cannot easily test. But I noticed that

```
❯ ldd $(nix-build -A intel-compute-runtime --no-out-link)/lib/intel-opencl/libigdrcl.so | grep "not found"
ldd: warning: you do not have execution permission for `/nix/store/fm1qf9y3hazwpgjpc9s0cs9nwq7m4389-intel-compute-runtime-20.02.15268/lib/intel-opencl/libigdrcl.so'
	libstdc++.so.6 => not found
```

I wonder if that could be the culprit (I don't know exactly how the OpenCL ICD mechanism loads runtimes).
