From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Tue, 05 Oct 2021 15:01:38 +0000
Message-ID: <137601.c934491574@nixpkgs.nixlore.dev>
In-Reply-To: <137601@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#issuecomment-934491574
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fzakaria I think these variables should be added to `sysdeps/generic/unsecvars.h` so that they're ignored in setuid programs. The code reading those files is probably not written with the assumption that they can be redirected to untrusted user input, nor do setuid programs expect that the user can override protocol/port numbers...
