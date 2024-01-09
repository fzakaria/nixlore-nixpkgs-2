From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh*: 9.4p1 -> 9.5p1
Date: Tue, 09 Jan 2024 02:18:20 +0000
Message-ID: <259051.c1882198890@nixpkgs.nixlore.dev>
In-Reply-To: <259051@nixpkgs.nixlore.dev>
References: <259051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259051#issuecomment-1882198890
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When updating from nixos-23.05 to nixos-23.11, I found that commit 2d99e37a9b78efe8aefdc77d2c7e6cb50896e70a (bumping openssh from 9.4p1 to 9.5p1) causes _significant_ slowness with X11 forwarding over SSH.

With 9.4p1, X11 forwarding over SSH seemed mostly instant (as if I was just using an X11 application on my local machine), while with 9.5p1, X11 forwarding is unbearably slow (as if I was using an X11 forwarding to a machine on the other side of the world, over a very slow link).  When testing this, I was SSH'ing to the same machine on my local network, so I would expect X11 forwarding to be very fast.

I need to check the release notes for 9.5p1, and possibly the commit history to see if anything pops out.  But I wanted to leave a comment in case anyone else noticed this and was experiencing a similar slowness.

_edit_: I should also add that the problem with slowness in X11 forwarding over SSH was caused by using the SSH CLI client.  The version of the SSH server that I am connecting to doesn't seem to have any affect on the speed of X11 forwarding.  Also, the local and remote versions of Xorg don't seem to have any affect on the speed of X11 forwarding.
