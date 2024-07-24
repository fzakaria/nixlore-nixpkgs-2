From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: add a section about including patches
Date: Wed, 24 Jul 2024 07:03:28 +0000
Message-ID: <246766.c2247060151@nixpkgs.nixlore.dev>
In-Reply-To: <246766@nixpkgs.nixlore.dev>
References: <246766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246766#issuecomment-2247060151
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to express concern here that while the `compare` endpoint is definitely the way to go for reproducibility it introduces an issue.
> 
> Github patches are inherently unstable as reported here https://github.com/orgs/community/discussions/12531. The commit hashes may change in length when the repository grows, but also just randomly as I explain in more detail [here](https://github.com/orgs/community/discussions/12531#discussioncomment-10133721).
> 
> For `commit` endpoint patches this can be fixed by appending `?full_index=1` to the URL. This makes the commit hashes full size. Therefore I would suggest to add that to the guide.
> 
> Unfortunately, this doesn't work for the `compare` endpoint as I outline [here](https://github.com/orgs/community/discussions/12531#discussioncomment-10133721). For small projects this doesn't seem to cause issues, but for large projects like nixpkgs it's easy to get changes. I hope Github reacts to the report and fixes this completely by defaulting to `full_index=1`, which seems to be a sane default to me. This would also mean that we can drop adding `?full_index=1` to every url from this guide.

Isn't fetchpatch [supposed to fix this](https://github.com/NixOS/nixpkgs/blob/633ae2570ec145a008d7703886e78faa24b9c1bd/pkgs/build-support/fetchpatch/default.nix#L1)?
