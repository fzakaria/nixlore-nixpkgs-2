From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 13:31:44 +0000
Message-ID: <120571.c826325180@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#issuecomment-826325180
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we do this, shouldn't we restrict read access to only those paths we want to back up?


With `cap_dac_read_search` we bypass all permissions checks and are able to read everything. Without it and with only `ReadOnlyPaths` we would still rely on file and directory permissions. So I'm not exactly sure how to accomplish this.
