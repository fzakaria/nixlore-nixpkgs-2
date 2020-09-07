From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clinfo segfaults with AMD ROCm OpenCL stuff installed
Date: Mon, 07 Sep 2020 06:27:03 +0000
Message-ID: <97311.c688066287@nixpkgs.nixlore.dev>
In-Reply-To: <97311@nixpkgs.nixlore.dev>
References: <97311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97311#issuecomment-688066287
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your bug report!

Odd, works here on a Radeon VII:

```
% result/bin/clinfo | grep "Device Name" | head -n1
  Device Name                                     gfx906
```

Could you give the output of?

```
$ ldd `which clinfo`
$ ldd `cat /run/opengl-driver/etc/OpenCL/vendors/amdocl64.icd`
```

Also, it would be useful to get a backtrace of the segmentation fault:

```
$ gdb clinfo
run
bt
```
