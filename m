From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Tue, 10 May 2022 14:22:03 +0000
Message-ID: <172237.c1122465137@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#issuecomment-1122465137
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some fields to bootspec for secure boot certificates/keys

This is definitely out of scope for bootspec, as those are configuration options that apply to the bootloader installation tool, and are highly policy-driven. Note that the RFC specifically mentions SecureBoot. Indeed, I have implemented secureboot against bootspec.

> as well as a field for a hash of the current system closure for a TPM to verify against
> [...]
> Perhaps even some fields for kernel, bootloader, and any related hashes we could stick in a TPM and verify against

These may be useful fields, though I omitted them because those can be safely derived by the bootloader installation tool. For that reason, I'm not sure they should be included in the spec. This may be worth discussion in https://github.com/NixOS/rfcs/pull/125.

> NixOS is very unique in that we can guarantee a certain set of software and data to be present and be what we are booting into, and we can update the TPM and secure boot keys/certs every `nixos-rebuild`.

This is one of the very reasons it isn't appropriate to make those keys part of the system's closure: the policy of which keys and when they rotate is infinitely variable, and these parameters are very likely independent of a specific system closure. Embedding this information into the bootspec encodes policy which shouldn't be encoded.

As an aside, I didn't want to put too much of a point on it but: we worked on bootspec for precisely this reason: making SecureBoot work for different use cases.
