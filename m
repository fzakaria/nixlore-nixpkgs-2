From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Mon, 14 Dec 2020 21:23:27 +0000
Message-ID: <97145.c744719132@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-744719132
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just passes the path via the kernel cmdline

There is no filesystem that the kernel is aware of at that point in time.

You're being misled :).

* * *

Here, in the list of parameters, there is confirmation:

> In addition, the following text indicates that the option:
> 
> ```
> BOOT    Is a boot loader parameter.
> ```
>
> Parameters denoted with BOOT are actually interpreted by the boot loader, and have no meaning to the kernel directly. Do not modify the syntax of boot loader parameters without extreme need or coordination with The Linux/x86 Boot Protocol.

[...]

> ```
>         initrd=         [BOOT] Specify the location of the initial ramdisk
> ```

* https://www.kernel.org/doc/html/latest/admin-guide/kernel-parameters.html

* * *

For EFI stubs, `initrd=` is explained:

> Like most boot loaders, the EFI stub allows the user to specify multiple initrd files using the “initrd=” option. **This is the only EFI stub-specific command line parameter, everything else is passed to the kernel when it boots**.

 * https://www.kernel.org/doc/html/latest/admin-guide/efi-stub.html

I added emphasis on the section explaining how it's not the kernel that is handling the `initrd` parameter, but `efistub`.
