From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuration checks during activation phase
Date: Wed, 10 Feb 2021 10:26:59 +0000
Message-ID: <95090.c776608133@nixpkgs.nixlore.dev>
In-Reply-To: <95090@nixpkgs.nixlore.dev>
References: <95090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95090#issuecomment-776608133
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no timeline when to implement this, but I think the following could work:

1. Make a mountnamespace that bind mounts `/etc/*` minus symlinks to /etc/static and all directories int `/` to a temp directory $tmpdir
2. Setup the new symlinks in `$tmpdir/etc`
3. Chroot to $tmpdir and run all checks

If this succeeds than the activation could continue to roll out.
