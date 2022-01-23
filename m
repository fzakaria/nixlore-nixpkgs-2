From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feature request: use Fedora's pre-signed UEFI shim to support Secure Boot systems
Date: Sun, 23 Jan 2022 06:21:54 +0000
Message-ID: <156270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156270
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

My gaming PC really wanted to upgrade to Windows 11 and now it has Secure Boot enabled and I'd prefer not to disable it.

While I'm a bit skeptical of (what I understand of) rhboot/shim, it seems it will allow enrolling any other extra binary at boot time. This is useful for us, since we should presumably be able to just drop in the pre-built shim and then allow users to as-needed add signatures for their next stage bootloader.

(now that I think about it, since the shim is already signed and will already boot anywhere the default UEFI Secure Boot signing keys are enrolled, then it doesn't really represent any risk for us to have a module to optionally deploy this and poke an EFI entry with `efibootmgr`. A would-be attacker would generally be able to side-load the shim into the ESP or boot-from-media into the shim anyway.)

I'm not really sure how the shim finds it's next stage to attempt to boot though.

Also, I'm curious if you considered this @grahamc when evaluating nixos + secure boot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156270
