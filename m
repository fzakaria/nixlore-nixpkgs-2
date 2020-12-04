From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 15:00:40 +0000
Message-ID: <95226.c738831286@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738831286
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know what it means by `error: assets/voxygen/audio/ambient/wind.ogg: cannot add to the index - missing --add option? `
> 
> There's no `--add` flag for `git lfs checkout`, but that's the command producing the error. I don't really know how this works, tbh.
> 
> I went through the process manually with a local clone of the repo and it worked fine.

That sounds like the index file is missing in the repo, which git-lfs can't operate without. Can you try putting `git checkout ${args.rev}` after adding the remote? TBH I don't see how it will help since `fetchgit` should already do that... But maybe that will work?

I can add a way to override the version & git-lfs command so that git and git-lfs commands won't run (we use git to determine what to put in the version string, both in game and in Nix derivation) and then you should be able to fetch it via `fetchFromGitLab`, which should have the assets too (downloading an archive from GitLab does at least). It would work, but I feel that's kinda dirty.
