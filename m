From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Mon, 09 May 2022 22:31:51 +0000
Message-ID: <172237.c1121647095@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#issuecomment-1121647095
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this isn't too out-of-scope, but I think it may be a good idea to add some fields to bootspec for secure boot certificates/keys as well as a field for a hash of the current system closure for a TPM to verify against. Perhaps even some fields for kernel, bootloader, and any related hashes we could stick in a TPM and verify against, that aren't already included in the nixos system closure. (eg. kernel, bootloader, etc on /boot as ESP partition)
NixOS is very unique in that we can guarantee a certain set of software and data to be present and be what we are booting into, and we can update the TPM and secure boot keys/certs every ``nixos-rebuild``. The implementation of this goes out of scope, but I wanted to explain why adding those fields may be a good idea for a future case.
