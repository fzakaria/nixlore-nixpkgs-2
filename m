From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-rebuild switch due to cpio segfault
Date: Sun, 22 Nov 2020 19:20:23 +0000
Message-ID: <102624.c731825826@nixpkgs.nixlore.dev>
In-Reply-To: <102624@nixpkgs.nixlore.dev>
References: <102624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102624#issuecomment-731825826
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Soo, I managed to get out of this situation by executing a `nix-collect-garbage -d` and then a `nixos-rebuild switch`, but this was a very stressful experience, because nixos had deleted every boot entry, and failed midway, so for a while, I did not have any boot entry :fearful: 
> 
> From what I have gathered, every program using the old version of glibc just segfaulted, so when trying to add boot entries of my old generations, it tried to append the initrd secrets, failed, and no boot entry was written.
> 
> I'm not sure why the programs using the old glibc segfaulted, but I think that at least we should ensure that we have some boot entries ^^ (either by continuing after an error, or restoring the previous entries)

So I ran into this and before I realised what had happened rebooted to find no boot entries.  I'm now trying to overcome this from an install media.  Any guidance that you can provide to roughly do the equivalent? Do I need to do a nixos-enter and drop the old generations? 

I'll also try dropping the hardened profile and see if that is the cause.
