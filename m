From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.4.6-zen1 -> 6.4.7-zen1; linuxKernel.kernels.linux_zen: 6.4.6-lqx1 -> 6.4.7-lqx1
Date: Tue, 01 Aug 2023 08:58:40 +0000
Message-ID: <246433.c1659878713@nixpkgs.nixlore.dev>
In-Reply-To: <246433@nixpkgs.nixlore.dev>
References: <246433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246433#issuecomment-1659878713
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building linux-zen fails with an ICE:
>
> ```
> /nix/store/vnnc6kl8li1sh8qy02hxkj5p2pndk00m-linux-6.4.7-dev/lib/modules/6.4.7-zen1/source/drivers/scsi/qla4xxx/ql4_83xx.c:1584:1: internal compiler error: in pop_scope, at c/c-decl.cc:1382
>  1584 | }
>       | ^
> 0x1a12bc7 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
>         ???:0
> 0x1a13a17 internal_error(char const*, ...)
>         ???:0
> 0x69eab6 fancy_abort(char const*, int, char const*)
>         ???:0
> 0x6604bf pop_scope() [clone .cold]
>         ???:0
> 0x6ba80c pop_file_scope()
>         ???:0
> 0x778282 c_common_parse_file()
>         ???:0
> Please submit a full bug report, with preprocessed source (by using -freport-bug).
> Please include the complete backtrace with any bug report.
> See <https://gcc.gnu.org/bugs/> for instructions.
> make[4]: *** [/nix/store/vnnc6kl8li1sh8qy02hxkj5p2pndk00m-linux-6.4.7-dev/lib/modules/6.4.7-zen1/source/scripts/Makefile.build:252: drivers/scsi/qla4xxx/ql4_83xx.o] Error 1
> make[3]: *** [/nix/store/vnnc6kl8li1sh8qy02hxkj5p2pndk00m-linux-6.4.7-dev/lib/modules/6.4.7-zen1/source/scripts/Makefile.build:497: drivers/scsi/qla4xxx] Error 2
> make[3]: *** Waiting for unfinished jobs....
> ```
>
> Haven't looked through the lqx logs but the build fails too.

Interesting that @ofborg seems to have build it correctly.
