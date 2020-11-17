From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AQBanking cannot connect to OFX providers in 6.0.2
Date: Tue, 17 Nov 2020 22:16:59 +0000
Message-ID: <104095.c729247377@nixpkgs.nixlore.dev>
In-Reply-To: <104095@nixpkgs.nixlore.dev>
References: <104095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104095#issuecomment-729247377
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I fixed the first error, which appears to be a configuration incompatibility by reconfiguring the account with the gnucash aqbanking wizard.

Now I'm getting an assertion failure with the same test-case:

```
aqbanking-cli: buffer.c:275: GWEN_Buffer_GetUsedBytes: Assertion `bf' failed.

Program received signal SIGABRT, Aborted.
0x00007ffff78c915a in raise () from /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libc.so.6
(gdb) backtrace
#0  0x00007ffff78c915a in raise () from /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libc.so.6
#1  0x00007ffff78b3548 in abort () from /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libc.so.6
#2  0x00007ffff78b342f in __assert_fail_base.cold.0 () from /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libc.so.6
#3  0x00007ffff78c1ad2 in __assert_fail () from /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libc.so.6
#4  0x00007ffff7c9a3d9 in GWEN_Buffer_GetUsedBytes () from /nix/store/ccmhdqbgs28c29bpq1x86xrdk2wjrs3m-gwenhywfar-5.1.3/lib/libgwenhywfar.so.79
#5  0x00007ffff7efbb8c in AO_V2_RequestStatements () from /nix/store/15wi0fgjphvxiqhans7m1rhdy59zfld8-aqbanking-6.0.2/lib/libaqbanking.so.44
#6  0x00007ffff7eb8886 in AO_Provider_RequestStatements () from /nix/store/15wi0fgjphvxiqhans7m1rhdy59zfld8-aqbanking-6.0.2/lib/libaqbanking.so.44
#7  0x00007ffff7eb8f40 in AO_Provider_SendCommands () from /nix/store/15wi0fgjphvxiqhans7m1rhdy59zfld8-aqbanking-6.0.2/lib/libaqbanking.so.44
#8  0x00007ffff7de31b3 in AB_Banking_SendCommands () from /nix/store/15wi0fgjphvxiqhans7m1rhdy59zfld8-aqbanking-6.0.2/lib/libaqbanking.so.44
#9  0x000000000040ca91 in execBankingJobs ()
#10 0x000000000040a510 in request ()
#11 0x00000000004067af in main ()
```
