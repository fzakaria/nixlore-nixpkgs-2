From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_78 fails to build on staging
Date: Sun, 22 Nov 2020 00:54:20 +0000
Message-ID: <104483.c731659777@nixpkgs.nixlore.dev>
In-Reply-To: <104483@nixpkgs.nixlore.dev>
References: <104483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104483#issuecomment-731659777
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it is worth I ran a bisect on this:

```
git bisect start
# bad: [54cb417ba00a7a1463fcd32fc6f58eae09aa5ce8] Merge staging-next into staging
git bisect bad 54cb417ba00a7a1463fcd32fc6f58eae09aa5ce8
# bad: [8d210e2ea42f5a6ef10320800355ecd4b49fb428] python3.pkgs.pipInstallHook: don't warn on script installation
git bisect bad 8d210e2ea42f5a6ef10320800355ecd4b49fb428
# good: [6625284c397b44bc9518a5a1567c1b5aae455c08] Merge pull request #104182 from helsinki-systems/fix/gst-plugins-bad
git bisect good 6625284c397b44bc9518a5a1567c1b5aae455c08
# good: [f7ec01ab6c91b30cc1df54cd49151e401b3fdcb0] mailutils: fix cross-compilation
git bisect good f7ec01ab6c91b30cc1df54cd49151e401b3fdcb0
# good: [26803925aa41f3ba67d70facc5c020aa20cf70a8] ngspice: 32 -> 33
git bisect good 26803925aa41f3ba67d70facc5c020aa20cf70a8
# good: [96fb471fc76ee76604ef63b43bb8e9ef0205f48b] libevdev: 1.9.1 -> 1.10.0
git bisect good 96fb471fc76ee76604ef63b43bb8e9ef0205f48b
# good: [354a3b92b4daba501c99329352a646b627f1c848] gmp: 6.2.0 -> 6.2.1
git bisect good 354a3b92b4daba501c99329352a646b627f1c848
# bad: [346b2212c7c2b4684c95372fec4d34c3c01370cd] pythonPackages.pybind11: 2.5.0 -> 2.6.1
git bisect bad 346b2212c7c2b4684c95372fec4d34c3c01370cd
# good: [5354cd0a162a4a262fa03f4bfaed7de01d589271] ghc: Use a real URL for D5123.diff
git bisect good 5354cd0a162a4a262fa03f4bfaed7de01d589271
# bad: [27d3a18ac7d34b66a14b634cb785e8c8caef024b] buildPython*: don't catch conflicts when cross-compiling
git bisect bad 27d3a18ac7d34b66a14b634cb785e8c8caef024b
# bad: [6501d9880c3f612afd417e7c45fff2f58f19009a] talloc: fix cross-compilation to 32-bit platforms
git bisect bad 6501d9880c3f612afd417e7c45fff2f58f19009a
# bad: [11806b6ede420bbdb980ca1c36918b71e9ddc0a2] cpython: fix finding headers when cross-compiling extension modules
git bisect bad 11806b6ede420bbdb980ca1c36918b71e9ddc0a2
# first bad commit: [11806b6ede420bbdb980ca1c36918b71e9ddc0a2] cpython: fix finding headers when cross-compiling extension modules
```

Reverting 11806b6ede420bbdb980ca1c36918b71e9ddc0a2 seems to fix it.
