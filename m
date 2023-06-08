From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: fix dynamic loader
Date: Thu, 08 Jun 2023 22:21:35 +0000
Message-ID: <236258.c1583464598@nixpkgs.nixlore.dev>
In-Reply-To: <236258@nixpkgs.nixlore.dev>
References: <236258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236258#issuecomment-1583464598
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can go to the "Checks" tab of this PR, click "OfBorg" and look at the logs for one of the two failed darwin jobs: https://logs.ofborg.org/?key=nixos/nixpkgs.236258&attempt_id=5cd11477-b9b4-4554-943a-c9b18c1094bc

autoPatchelfHook has `meta.platforms` set to `linux`, so attempting to evaluate it on darwin breaks.

Apparently the darwin equivalent is `fixDarwinDylibNames` (cf https://github.com/NixOS/nixpkgs/pull/163924), do we need to add that as well?
