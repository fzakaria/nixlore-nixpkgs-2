From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Megasync fails to build
Date: Thu, 05 Nov 2020 13:43:20 +0000
Message-ID: <102634.c722386082@nixpkgs.nixlore.dev>
In-Reply-To: <102634@nixpkgs.nixlore.dev>
References: <102634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102634#issuecomment-722386082
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the real error:
```
control/CrashHandler.cpp: In function 'void signal_handler(int, siginfo_t*, void*)':
control/CrashHandler.cpp:210:20: error: 'sys_siglist' was not declared in this scope; did you mean 'sys_sigdelset'?
  210 |             oss << sys_siglist[sig] << " (" << sig << ") at address " << std::showbase << std::hex << info->si_addr << std::dec << "\n";
      |                    ^~~~~~~~~~~
      |                    sys_sigdelset
```
Can you provide the latest NixOS version in which you had this package working? I'd like to bisect the tree and see when exactly it got broken.
