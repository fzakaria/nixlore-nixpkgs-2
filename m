From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: Add a persistent option
Date: Sat, 22 May 2021 01:42:25 +0000
Message-ID: <123434.c846329911@nixpkgs.nixlore.dev>
In-Reply-To: <123434@nixpkgs.nixlore.dev>
References: <123434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123434#issuecomment-846329911
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we want to act on the following as part of this PR, but will mention this here either way:
Since we add the ability to start on boot, it's a lot more likely that we run into the case where you try to back up to a remote server before the network starts up, causing the run to fail.

It seems like this is fixable by adding
```
wants = [ "network-online.target" ];
after = [ "network-online.target" ];
```
to either the timer or service. I think we could automatically detect remote usage by checking for "@" in the string for the repo, and possibly provide a setting to override.
