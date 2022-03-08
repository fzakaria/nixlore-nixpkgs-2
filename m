From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spark: init 3.2.1 and test on aarch64-linux
Date: Tue, 08 Mar 2022 13:35:00 +0000
Message-ID: <160075.c1061783708@nixpkgs.nixlore.dev>
In-Reply-To: <160075@nixpkgs.nixlore.dev>
References: <160075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160075#issuecomment-1061783708
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! The diff looks good. I'll try running some workloads on aarch64 in a few hours. Was there any reason you left spark3 pointing to the older version?

My thought was that I'd rather have a separate PR that changes the version spark3 alises. Does that make sense? I'm not familiar with what best practices are regarding bumping to a new minor release.

EDIT: I think I'd prefer to keep it at spark 3.1.2 since there's more tooling built around that version than the newer one. For example, AWS Glue and AWS EMR both use 3.1.2. I'd hate for an end-user to end up developing locally with a version which is newer and when they deploy, find out that they used a new feature or that the runtime behavior is different.

EDIT2: Although, I am not a maintainer, so I defer to your judgement!
