From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle builtin modules better
Date: Fri, 03 Jul 2020 09:19:11 +0000
Message-ID: <92081.c653445521@nixpkgs.nixlore.dev>
In-Reply-To: <92081@nixpkgs.nixlore.dev>
References: <92081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92081#issuecomment-653445521
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xaverdh should be just another dummy variable in the `read` command, so yes … I don't know how to make it emit arguments though, because I'm not aware of a module name that produces arguments …

Well if you set a module parameter in the kernel command line (e.g. via `boot.kernelParams`) that shows up in the `modprobe` output. E.g. something like `boot.kernelParams = [ "i915.enable_psr=1" ]` should reproduce the issue if you have intel hardware.

**update**: I can confirm that with your pr and an additional parameter to `read` my issue is fixed.
**update2**: To be more specific, the error to look for is something like `modinfo: ERROR: Module alias enable_psr=1 not found.`
