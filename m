From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Tue, 14 Sep 2021 08:59:51 +0000
Message-ID: <137601.c918955396@nixpkgs.nixlore.dev>
In-Reply-To: <137601@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#issuecomment-918955396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the feedback -- I changed to a 'work in progress' status while I continue to noodle on this.
> 
> Anyone with more familiarity in glibc: I'm trying to find the _read_ call for the protocols file so I can do a fallback check there when the file is missing.

Should be this one: glibc/nss/nss_files/files-proto.c

The easiest would be probably some ifdef here: https://github.com/bminor/glibc/blob/5f07d47e4b3d137edfbe3ea6c4eeba1ea6cfa54d/nss/nss_files/files-XXX.c#L76
that would include alternative locations if first one is not found (ENOENT).
