From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: /etc/shadow owned by root:shadow
Date: Thu, 24 Sep 2020 20:29:48 +0000
Message-ID: <98676.c698572268@nixpkgs.nixlore.dev>
In-Reply-To: <98676@nixpkgs.nixlore.dev>
References: <98676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98676#issuecomment-698572268
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I found my problem: if I use `my $uid = getpwnam "root";`, `$uid` becomes the `$uid` returned by the list of `getpwnam` (same for `$gid`).

Now this can be totally in Perl :)

EDIT: I put it in a scope because I saw `$gid` and `$uid` used elsewhere and didn't want to affect those (if it's even possible to do so). I can remove that if desired.
