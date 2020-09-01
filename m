From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfsd: run rpc-statd as a normal user
Date: Tue, 01 Sep 2020 00:41:22 +0000
Message-ID: <96844.c684122822@nixpkgs.nixlore.dev>
In-Reply-To: <96844@nixpkgs.nixlore.dev>
References: <96844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96844#issuecomment-684122822
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is somewhat confusing if you aren't familiar with the internals of `nfs`. Since you aren't running the service as the `statd` user the module simply appears to be creating a user for no apparent reason (if you don't know that `rpc.statd` will drop privileges based on the ownership of a directory, which I did not know). A comment would go a long way.

If we look at the `mkdir` usage in the `preStart` this starts to look like a mild security concern. If `/var/lib/nfs` is blown away for some reason and `tmpfiles` doesn't have a chance to run then the `mkdir` command will create directories owned by `root` and we're back to the (bad) situation the module is currently in. I would recommend removing all (or at least as much) usage of `mkdir` as possible here in favour of another solution (like `tmpfiles.rules`). It would become even easier if we made an attribute set to replace the `exports` option... but now I'm starting to make massive scope creep on this PR :laughing: 

If we merge this PR now as is would you have capacity to either work on or review a PR which replaced the `exports` option with an attribute set?
