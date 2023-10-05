From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 22:52:51 +0000
Message-ID: <259039.c1749763853@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1749763853
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree this is beneficial and don't see any issues after a semi-thorough read (I didn't try to go and see for myself what glibc does on startup that musl doesn't though).

I've only looked at code that pays attention to `__libc_enable_secure` and/or `AT_SECURE`, but I didn't find anything significant that I haven't already listed in this thread. More eyeballs are definitely welcome, though.

> Three potential future ideas:
> 
> 1. For most wrappers, we don't need to preserve ~any env vars. We could have a configuration option per wrapper that switches to a mode where only explicitly configured variables are preserved.

I'm very much in favour of this, and had been considering it myself. I'm happy to drop a patch for that soon.

Figuring out what env vars we need to whitelist for all of the programs we wrap generates a fair amount of long-tail work and will probably cause a bunch of small breakages, but I think it's worth giving a shot.


> 2. Maybe we could avoid going through exec()? If we could, we could avoid the thrice-damned capability handling across exec() that prevents one from simulating file capabilities. The reason I'm doubtful this is possible is that I don't think that /proc/self/exe ever gets repointed.

The only mechanism I can think of here is a bit cursed: we could operate as a program interpreter ourselves, such that exec doesn't even come into the picture. It'd be a bit of work to make work across architectures, but it's not insurmountable.

The program interpreter is just a slightly unusual static binary in essence. It does have to do a little bit of ELF parsing, but the binaries we are wrapping are by definition already entrusted with the privileges the wrapper runs with, so that's not too concerning.


> 3. Maybe we could somehow actually simulate file capabilities?

Quoting from myself in a [sub-thread](https://github.com/NixOS/nixpkgs/pull/259039#discussion_r1348005699):

> The kernel code that sets AT_SECURE sets it in three cases: UID/GID ≠ effective UID/GID, file capability bits (but not ambient caps, as discussed), and LSMs requesting it.
> 
> I don't have much experience with LSMs, but I think it would be very worthwhile to research either figuring out how to configure an existing LSM to cover this, or writing a small LSM of our own.
> 
> Having a single entry point for legitimate privilege escalation is a security boon in many ways, but the ambient capability case throws a bit of a wrench in the works. If we cover it with an LSM, we should be golden.

Relying on an LSM for this core a mechanism isn't _ideal_, since it'll silently fail if people are running unusual kernels (eg on embedded devices), but getting a bit more serious about making use of available kernel-side security facilities seems like a valuable general effort.
