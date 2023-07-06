From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nvidia module requires `pkgsi686Linux.nvidia-vaapi-driver` to be built
Date: Thu, 06 Jul 2023 08:19:33 +0000
Message-ID: <241539.c1623201090@nixpkgs.nixlore.dev>
In-Reply-To: <241539@nixpkgs.nixlore.dev>
References: <241539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241539#issuecomment-1623201090
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

       > Project version: 0.1
       >
       > meson.build:1:0: ERROR: Executables created by c compiler gcc are not runnable.
       >

This is quite suspicious since it never even begins compiling the driver. I tried building on my machine and I get an entirely different output and it builds successfully:

        Project name: nvidia-vaapi-driver
        Project version: 0.1
        C compiler for the host machine: gcc (gcc 12.3.0 "gcc (GCC) 12.3.0")
        C linker for the host machine: gcc ld.bfd 2.40

Furthermore the `pkgsi686Linux` package set is explicitly meant for compiling 32-bit executables on 64-bit linux so I suspect your issue is something else.
