From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail generating invalid script when Fish is in use
Date: Thu, 17 Feb 2022 17:15:01 +0000
Message-ID: <160389.c1043204514@nixpkgs.nixlore.dev>
In-Reply-To: <160389@nixpkgs.nixlore.dev>
References: <160389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160389#issuecomment-1043204514
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you running the produced executable?

I remember reading a while ago that the shell does not handle shebangs but rather the kernel (https://natanyellin.com/posts/shebang-python-bad-interpreter-m/#fn:1). So .... from the produced error messages, why is fish interpreting the file? Shouldnt the interpreter (in this case bash) be responsible for that?

In either case, how are calling executable? Eg are you doing `./result/bin/discord` or `source ./result/bin/discord` (or fish equivalent)? I dont think you should run the latter as that would cause fish to interpret the file instead of the specified bash shebang.

 Also, what happens if you start it from bash and set `SHELL=/run/current-system/sw/bin/bash`?
