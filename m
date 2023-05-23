From: "lhmouse" <lhmouse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_mcfgthreads_git_=E2=86=92_1.5-ga.2?=
Date: Tue, 23 May 2023 08:57:56 +0000
Message-ID: <233099.c1558848786@nixpkgs.nixlore.dev>
In-Reply-To: <233099@nixpkgs.nixlore.dev>
References: <233099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233099#issuecomment-1558848786
X-GitHub-Login: lhmouse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old implementation, which had the DLL name `mcfgthread-12.dll` did not make use of libtool, which was partly the reason why static linking was not supported. The new implementation uses libtool for version management and by default builds a static library and a shared library at the same time.

That's already breakage, but there's more: Previously, if a TLS key was deleted, all destructors would be called for each TLS value that had been set with that key, mimicking the behavior of `FlsFree()` [^1]. The new implementation tries to be more compliant to standards: Such destructors are only called upon a thread's exit; none of returning from `main()`, calling `exit()` and freeing a TLS key shall invoke destructors of TLS keys [^2].

The `mcf` thread model, basing on the new implementation, has been merged into GCC 13 [^3] and is part of the official release.


[^1]: https://learn.microsoft.com/en-us/windows/win32/api/fibersapi/nf-fibersapi-flsfree
[^2]: https://en.cppreference.com/w/c/thread/tss_create
[^3]: https://github.com/gcc-mirror/gcc/commit/f036d759ecee538555fa8c6b11963e4033732463
