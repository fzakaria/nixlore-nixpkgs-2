From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2020.Q4.6: Internal compiler error
Date: Thu, 17 Dec 2020 12:14:04 +0000
Message-ID: <107017.c747403422@nixpkgs.nixlore.dev>
In-Reply-To: <107017@nixpkgs.nixlore.dev>
References: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017#issuecomment-747403422
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix run nixpkgs#diffoscope -- --max-diff-input-lines 0 /nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6 /nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6.check
--- /nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6
+++ /nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6.check
│   --- /nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6/lib
├── +++ /nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6.check/lib
│ │   --- /nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6/lib/amdvlk64.so
│ ├── +++ /nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6.check/lib/amdvlk64.so
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -2932,15 +2932,15 @@
│ │ │  AWAVAUATUH
│ │ │  []A\A]A^A_
│ │ │  AWAVAUATUSH
│ │ │  []A\A]A^A_
│ │ │  ug[]A\A]A^
│ │ │  []A\A]A^A_
│ │ │  []A\A]A^A_
│ │ │ -:18 2020H
│ │ │ +:33 2020H
│ │ │  AWAVAUATUSH
│ │ │  D$$D;t$$tKH
│ │ │  []A\A]A^A_
│ │ │  AWAVAUATUSH
│ │ │  []A\A]A^A_
│ │ │  AVAUATUH
│ │ │  []A\A]A^A_
│ │ │ @@ -93822,15 +93822,15 @@
│ │ │  VK_KHR_get_display_properties2
│ │ │  VK_EXT_direct_mode_display
│ │ │  AMD open-source driver
│ │ │  Vulkan%d
│ │ │  AppGpuId
│ │ │  TurboSync
│ │ │  0x%016llX-%llu
│ │ │ -Wed Dec 16 10:08
│ │ │ +Thu Dec 17 11:21
│ │ │  vkGetPrivateDataEXT
│ │ │  vkSetPrivateDataEXT
│ │ │  vkDestroyPrivateDataSlotEXT
│ │ │  vkCreatePrivateDataSlotEXT
│ │ │  vkGetPhysicalDeviceFragmentShadingRatesKHR
│ │ │  vkCmdSetFragmentShadingRateKHR
│ │ │  vkCmdSetStencilOpEXT
│ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ @@ -751799,15 +751799,15 @@
│ │ │   jmpq   590d88 <vkCreateInstance@@Base+0xf9b8>
│ │ │   xchg   %ax,%ax
│ │ │   movabs $0x7ffffffffffffff8,%r12
│ │ │   jmp    59176e <vkCreateInstance@@Base+0x1039e>
│ │ │   nopl   0x0(%rax)
│ │ │   movdqa 0x233fac8(%rip),%xmm0        
│ │ │   movb   $0x0,0x680(%rsp)
│ │ │ - movabs $0x303230322038313a,%rax
│ │ │ + movabs $0x303230322033333a,%rax
│ │ │   mov    %rax,0x678(%rsp)
│ │ │   movups %xmm0,0x668(%rsp)
│ │ │   jmpq   59152c <vkCreateInstance@@Base+0x1015c>
│ │ │   mov    0xa8(%rsp),%rbp
│ │ │   lea    0x28(%r12),%rcx
│ │ │   mov    0xa0(%rsp),%rax
│ │ │   mov    %rcx,%rsi
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -310052,15 +310052,15 @@
│ │ │    0x028d1210 ffffffff 08000000 ffffffff 08000000 ................
│ │ │    0x028d1220 00000100 10000000 10000000 10000000 ................
│ │ │    0x028d1230 00020000 00020000 00020000 01000000 ................
│ │ │    0x028d1240 0d000000 0d000000 01000000 01000000 ................
│ │ │    0x028d1250 00000000 06000000 ffffffff 00000000 ................
│ │ │    0x028d1260 ffffffff ffffffff ffffffff 0d000000 ................
│ │ │    0x028d1270 01000000 01000000 00000000 01000000 ................
│ │ │ -  0x028d1280 57656420 44656320 31362031 303a3038 Wed Dec 16 10:08
│ │ │ +  0x028d1280 54687520 44656320 31372031 313a3231 Thu Dec 17 11:21
│ │ │    0x028d1290 06000000 00000000 01000000 02000000 ................
│ │ │    0x028d12a0 0000003d 00000000 00000000 00000000 ...=............
│ │ │    0x028d12b0 00000000 00000000 00000000 00000000 ................
│ │ │    0x028d12c0 eb51ccfd ce51ccfd dd51ccfd c751ccfd .Q...Q...Q...Q..
│ │ │    0x028d12d0 e451ccfd a951ccfd eb51ccfd eb51ccfd .Q...Q...Q...Q..
│ │ │    0x028d12e0 cb51ccfd ae51ccfd bd51ccfd a751ccfd .Q...Q...Q...Q..
│ │ │    0x028d12f0 c451ccfd 8951ccfd cb51ccfd cb51ccfd .Q...Q...Q...Q..
```
Offtopic: btw one of the reproducibility problems is the date.

I'm also for closing this.
