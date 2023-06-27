From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Tue, 27 Jun 2023 07:38:20 +0000
Message-ID: <186484.c1608960696@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#issuecomment-1608960696
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The status of this PR from my point of view is that it's ready to go, except that I don't want to see Nixpkgs fill up with patches (checked into the repo or not) that aren't going to ever go away.  If they had been submitted upstream and rejected, that would be different, because some upstreams would accept Serenity patches, and others wouldn't, and overall we wouldn't end up with too many.  But the problem here is that as far as I can tell, the Serenity folks haven't even attempted to upstream their patches, and that means that supporting Serenity will end up needing to apply lots of patches to lots of packages, none of which will ever go away unless something changes and they start trying to upstream them.  Maintaining a large number of packages with platform-specific conditionally-applied patches in Nixpkgs is no fun (I've done it), and I think that if we accept that approach, the platform support will end up being too difficult/annoying to maintain.

I really want to see Serenity support in Nixpkgs, but what I need to see to be happy with this PR is some movement on the Serenity side towards upstreaming their patches.  I understand that it hasn't been a big priority until now, because all the patches are only used in one place (either the Serenity build system or ports tree), but with Nixpkgs being a second provider of packages for Serenity, that changes, and getting the patches upstream becomes a lot more important.  I don't mind patching where upstreams reject Serenity support, but I don't think it would be sustainable to support a platform where upstreaming isn't even attempted.

@networkException recently asked me about the status of this PR, and told me (IIRC) that using LLVM instead of GCC for the Serenity platform would avoid the need for compiler patches.  So if nobody can be convinced to upstream the GCC patches, maybe that's an alternative, but it still doesn't solve the bigger issue that we should be asking "has this been submitted upstream?" every time somebody wants to apply a patch in Nixpkgs (not just for Serenity).
