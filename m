From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linbox: fatal error: CL/cl.h: No such file or directory
Date: Tue, 23 Mar 2021 13:42:16 +0000
Message-ID: <114471.c804912836@nixpkgs.nixlore.dev>
In-Reply-To: <114471@nixpkgs.nixlore.dev>
References: <114471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114471#issuecomment-804912836
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linbox checks for opencl support in the configuration phase and uses it if available. It detects opencl support on your machine without sandboxing if the header is present and tries to use it. I'm not sure why it fails to use it. Either way we should either support or [disable](https://github.com/linbox-team/linbox/blob/c48e8651f31c0c1d0dd49f8d31d06cbfe0f842d8/macros/ocl-check.m4#L30) opencl to avoid issues with unsandboxed builds.
