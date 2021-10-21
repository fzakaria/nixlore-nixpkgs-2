From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrs/update.sh: ensure tag is checked out
Date: Thu, 21 Oct 2021 00:36:25 +0000
Message-ID: <142413.c948138005@nixpkgs.nixlore.dev>
In-Reply-To: <142413@nixpkgs.nixlore.dev>
References: <142413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142413#issuecomment-948138005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're hash is sha256 the hash and sha265 attribute are interchangeable and make no difference except that all tooling needs to understand both.

And for updating just use nix-update which works like a charm and if anything in the future changes only one thing needs to be updated. If every package implements their own slightly different update script it is a maintenance nightmare and it will probably take a while until we found all update scripts that would be broken. Most custom update scripts are not even using common functions/tooling and implement their own sed or similar functions which can't be checked by nix eval or and update script test if there is no update.

Also if I someone would want to do a supplychain attack it would be easier to just submit a bad PR for a package than try to modify a GitHub repo. Or both to make it complete as a manual update won't be running this script.
