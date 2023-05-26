From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system76-scheduler breaks suspend and is unable to be stopped
Date: Fri, 26 May 2023 15:17:13 +0000
Message-ID: <234232.c1564547569@nixpkgs.nixlore.dev>
In-Reply-To: <234232@nixpkgs.nixlore.dev>
References: <234232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234232#issuecomment-1564547569
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting!  I definitely see no such behavior.

modprobe/rmmod of `kheaders` is indirectly caused by the `execsnoop` tool, that's just how BCC (BPF Compiler Collection) works (every tool compiles an injector program when started, and the injector source needs the headers of the running kernel to do its thing).

The only suspicious part of your setup that I can see is the Zen kernel.  I wonder if there are known problems with the Zen kernels and BPF in general or BCC in particular?  Could you try a vanilla kernel?
