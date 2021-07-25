From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.26.77 -> 1.27.108
Date: Sun, 25 Jul 2021 15:07:00 +0000
Message-ID: <131354.c886214962@nixpkgs.nixlore.dev>
In-Reply-To: <131354@nixpkgs.nixlore.dev>
References: <131354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131354#issuecomment-886214962
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't start
```
[10917:10917:0725/165828.425028:FATAL:double_fork_and_exec.cc(131)] execv /nix/store/pa1m0nqg6m3b1a1xdd36p09jbm8fa192-brave-1.27.108/opt/brave.com/brave/crashpad_handler: No such file or directory (2)
```

Probably due to a lack of elf interpreter patching
```
$ file /nix/store/pa1m0nqg6m3b1a1xdd36p09jbm8fa192-brave-1.27.108/opt/brave.com/brave/crashpad_handler 
/nix/store/pa1m0nqg6m3b1a1xdd36p09jbm8fa192-brave-1.27.108/opt/brave.com/brave/crashpad_handler: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 3.2.0, BuildID[sha1]=cb6b105e9842d9425b0d690cc529d9c0de43f7ef, stripped
```

going to try fixing that
