From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 4.0.2 -> 5.0.1
Date: Sun, 08 Oct 2023 01:49:20 +0000
Message-ID: <252945.c1751889963@nixpkgs.nixlore.dev>
In-Reply-To: <252945@nixpkgs.nixlore.dev>
References: <252945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252945#issuecomment-1751889963
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only new failure is in `edb` which is a direct user

```
/build/source/src/capstone-edb/Instruction.cpp:882:14: error: 'X86_INS_VCVTPD2DQX' was not declared in this scope; did you mean 'X86_INS_VCVTPD2DQ'?
  882 |         case X86_INS_VCVTPD2DQX: // FIXME: what's this?
      |              ^~~~~~~~~~~~~~~~~~
      |              X86_INS_VCVTPD2DQ
/build/source/src/capstone-edb/Instruction.cpp:883:14: error: 'X86_INS_VCVTPD2PSX' was not declared in this scope; did you mean 'X86_INS_VCVTPD2PS'?
  883 |         case X86_INS_VCVTPD2PSX: // FIXME: what's this?
      |              ^~~~~~~~~~~~~~~~~~
      |              X86_INS_VCVTPD2PS
[ 28%] Building CXX object src/CMakeFiles/edb.dir/graph/GraphWidget.cpp.o
```
