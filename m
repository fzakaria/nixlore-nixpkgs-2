From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Fri, 12 Sep 2025 01:50:36 +0000
Message-ID: <227914.c3283356727@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#issuecomment-3283356727
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, how easy or hard is it to extend this to x86_64? From what I understand, guix is already able to do that?

The two main hurdles are mes and tinycc, which both have the x86 support hardcoded in nixpkgs. Mes was trivial and just entailed replacing every instance of `x86` with a variable can switch to `x86_64`. It also seems to support 32-bit arm and 64-bit riscv, but I haven't tested them.

Tinycc seems to be more of an issue, which could also be related to issues with mes. Attempting to build the very first stage of tcc with mes, after un-hardcoding the target, gave the attached log:
[tinycc-boot-mes.log](https://github.com/user-attachments/files/22288035/tinycc-boot-mes.log)
