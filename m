From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Tue, 22 Aug 2023 07:57:49 +0000
Message-ID: <250626.c1687668904@nixpkgs.nixlore.dev>
In-Reply-To: <250626@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#issuecomment-1687668904
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fully agree that we should only do one treewide change once all the changes are in place. This treewide change should be done in a separate PR some time in the future.

The "treewide" commit in this PR just changes the things with mutual texlive dependencies (asymptote, biber, biber-ms) (I've added these to make `biber = biber.override { texlive = self; }` work, self doesn't have the compat-fixups applied yet). I can drop the changes to these programs and remove the overrides for now. As long as there is only one texlive, there should not be any problems.
Edit: done
