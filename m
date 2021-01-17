From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 17 Jan 2021 03:50:34 +0000
Message-ID: <100655.c761726891@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-761726891
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another problem was the dynamic linker. All of pressure vessels binaries expect /lib64/ld-linux-x86-64.so.2, but we don't have that. So I changed the scripts and code to call everything with an explicit linker, overridable through LD_LINUX.

Why didn't you provide `/lib64/ld-linux-x86-64.so.2` by running steam in a tiny `bwrap --tmpfs /lib64 --bind ${glibc.out}/lib64/ld-linux-x86-64.so.2 /lib64/ld-linux-x86-64.so.2`?

> There was also a small patch to capsule-capture-libs, as to allow passing a custom ld.so.cache location, which pressure-vessel-wrap would give to it.

We could also build a version of glibc for steam without ld.so.cache location patch (like we build an alternative `glibc_memusage`). (However #102178 also looks promising.)
