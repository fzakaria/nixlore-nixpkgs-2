From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmopolitan: unstable-2022-03-22 -> unstable-2022-06-15
Date: Wed, 15 Jun 2022 10:27:15 +0000
Message-ID: <177744.c1156295771@nixpkgs.nixlore.dev>
In-Reply-To: <177744@nixpkgs.nixlore.dev>
References: <177744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177744#issuecomment-1156295771
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, seccomp tests fail. Probably simplest to just disable them



```
error:test/libc/calls/seccomp_test.c:46: seccompStrictMode_evilProcess_getsKill9d() on localhost pid 91842 tid 91842
        EXPECT_EQ(0, seccomp(SECCOMP_SET_MODE_STRICT, 0, 0))
                need 0  (or 0 or  =
                 got -1 (or 0xffffffffffffffff)
        EINVAL/22/Invalid argument
        o//test/libc/calls/seccomp_test.com @ localhost
error:test/libc/calls/seccomp_test.c:51: EXPECT_TRUE() in seccompStrictMode_evilProcess_getsKill9d() on localhost pid 91838 tid 91838
        WIFSIGNALED(ws)
                need 1  (or 0x1 or '☺') 
                 got 0  (or 0 or 
        EUNKNOWN/0/No error information
        /build/source/o//test/libc/calls/seccomp_test.com
error:test/libc/calls/seccomp_test.c:52: seccompStrictMode_evilProcess_getsKill9d() on localhost pid 91838 tid 91838
        EXPECT_EQ(SIGKILL, WTERMSIG(ws))
                need 9  (or 0x9 or '○') =
                 got 0  (or 0 or 
        EUNKNOWN/0/No error information
        o//test/libc/calls/seccomp_test.com @ localhost
error:test/libc/calls/seccomp_test.c:62: seccompStrictMode_goodProcess_isAuthorized() on localhost pid 91843 tid 91843
        EXPECT_EQ(0, seccomp(SECCOMP_SET_MODE_STRICT, 0, 0))
                need 0  (or 0 or  =
                 got -1 (or 0xffffffffffffffff)
        EINVAL/22/Invalid argument
        o//test/libc/calls/seccomp_test.com @ localhost
2 / 27 tests failed
