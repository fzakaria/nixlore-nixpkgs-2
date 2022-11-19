From: "ReplayCoding" <ReplayCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Sat, 19 Nov 2022 03:41:05 +0000
Message-ID: <195512.c1320781446@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-1320781446
X-GitHub-Login: ReplayCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to discord adding a signature check against the discord binaries inside the Krisp module, which fail because we patch the binaries to make discord load properly in nixpkgs. Unfortunately we can't patch this from nixpkgs, since discord downloads modules at runtime. But it is possible to manually do it yourself by editing the file `~/.config/discord[canary]/<version>/modules/discord_krisp/discord_krisp.node` after discord downloads it.

Inside the function `discord::KrispInitialize`, we can see that it calls the function `discord::util::IsSignedByDiscord` (decompiled using ghidra):
```cpp
util::GetMyProcessFilename(&discord_exe_filename);
is_signed = util::IsSignedByDiscord(&discord_exe_filename);
if (is_signed) {
  // Load Krisp...
}
else {
  puts("Application not signed by Discord, Krisp is not enabled");
  return -3;
}
```
Looking at the assembly code for the linux version, we can patch the JZ instruction with a 2 byte NOP to go directly to the Krisp loading code, instead of failing:
```asm
LEA        RBX=>discord_exe_filename,[RSP + 0xe8]
MOV        RDI,RBX
CALL       discord::util::GetMyProcessFilename
MOV        RDI,RBX
CALL       discord::util::IsSignedByDiscord
TEST       is_signed,is_signed
JZ         return_application_not_signed_error ;; instruction is two bytes long
  ;; Code to load Krisp
return_application_not_signed_error:
  ;; Failure
```
I've attached an already patched file, which you can replace the already existing file mentioned above with after unpacking it with gunzip. It's based on the krisp module from discord version 0.0.21:

[discord_krisp.node patched ver.gz](https://github.com/NixOS/nixpkgs/files/10045992/discord_krisp.node.patched.ver.gz)
