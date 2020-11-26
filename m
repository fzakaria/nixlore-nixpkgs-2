From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 13.6.0 -> 13.6.1
Date: Thu, 26 Nov 2020 11:51:31 +0000
Message-ID: <104689.r539246841@nixpkgs.nixlore.dev>
In-Reply-To: <104689@nixpkgs.nixlore.dev>
References: <104689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104689#pullrequestreview-539246841
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works well in my manual testing (creating a repo, adding an ssh key, pushing commits, opening and merging an MR).

Just a thought - maybe the `Requires=` directive on the `gitaly` service should be changed to `BindsTo=`? This creates a stronger bond between them and `gitaly` will be stopped if `gitlab` fails for any reason, not just because it's manually stopped. I know this isn't really related to the PR, but it's such a small thing that it doesn't feel worth opening a separate PR over it.

Reviewed-by: talyz <talyz@users.noreply.github.com>
