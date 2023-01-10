From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Tue, 10 Jan 2023 09:17:52 +0000
Message-ID: <157070.c1376953219@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1376953219
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Example 1: Removing a kernel module

this could be solved much more elegantly with a proposal from @infinisil a while back: just don't string lists, use attrsets. list elements become keys, true/false become "present" vs "not present". you'd write `boot.initrd.availableKernelModules.tpm-tis = mkForce false`, which composes a lot better.

> Example 2: Fixing a boot script

adding some sort of patch functionality that is in any way resilient against unrelated modifications requires IFD and is thus not viable. what we *could* do though is to move all scripts that are currently defined inline in modules into files. once that's done you can redefine the script as being a derivation built from the stock script and a real patch. doing that would also give us the opportunity to clean up many (lack of) shell-escaping crimes.
