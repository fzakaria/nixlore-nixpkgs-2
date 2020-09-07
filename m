From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_netpbm:_10.89.1_=E2=86=92_10.91.2?=
Date: Mon, 07 Sep 2020 09:29:27 +0000
Message-ID: <97045.c688198003@nixpkgs.nixlore.dev>
In-Reply-To: <97045@nixpkgs.nixlore.dev>
References: <97045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97045#issuecomment-688198003
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using `buildPackages.makeWrapper` hoping it would fix the
interpolated shell variable

https://github.com/NixOS/nixpkgs/blob/b0a8a746b3d0edebf320b9923ba1cc8fefa0ee00/pkgs/top-level/all-packages.nix#L456-L457

but it produces the same derivation.

On Mon, 7 Sep, 2020 at 11:24, Jan Tojnar <jtojnar@gmail.com> wrote:
> Weird. I would expect the patchShebangsAuto hook to do the right
> thing wrt cross compilation. OR is the wrapProgram causing the issue?
>
> On Mon, 7 Sep, 2020 at 02:18, Christian Kampka
> <notifications@github.com> wrote:
>>> Could you clarify what the irregularities are?
>>>
>> Of course. After cross building from x86 to aarch64, the shebang
>> should point to an aarch64 version of bash, otherwise the script
>> would probably run into an exec error.
>>  The bash it points to however is the one of the build system
>>
>> $ file
>> /nix/store/j206pskg2yzyla1cnfrb9kb5n5bfvjgm-bash-4.4-p23/bin/bash
>> /nix/store/j206pskg2yzyla1cnfrb9kb5n5bfvjgm-bash-4.4-p23/bin/bash:
>> ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically
>> linked, interpreter
>> /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/ld-linux-x86-64.so.2,
>> for GNU/Linux 2.6.32, not stripped
>> —
>> You are receiving this because you authored the thread.
>> Reply to this email directly, view it on GitHub, or unsubscribe.
>>
>
>
