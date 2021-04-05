From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Mon, 05 Apr 2021 07:33:01 +0000
Message-ID: <118018.c813246704@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#issuecomment-813246704
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth, thank you for the review!

> > What did you imagine the multi-arch image scenario looking like?
> 
> The way I understood it was that the runtime would simply ignore the images with incompatible arch. That way a tarball with multiple images will have the desired behavior, despite having 'duplicate' images when only considering the name and tag.
> I haven't fully read up on this though, so I may be wrong.

I looked into multi-arch images a bit and it seems like `docker` provides an experimental `buildx` command which indeed seems to have that behavior. Unfortunately, I think the format is different to the tarball format expected by `docker load`. You might be correct in that it just works under the hood by the load command, if that's the case I'll add a test case that verifies this. If not, it would still be nice to look into what would be required to support this new format as well, though.
