From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: make it use SUID wrapped version of unix_ckpwd
Date: Thu, 27 Jan 2022 15:18:50 +0000
Message-ID: <156974.c1023322597@nixpkgs.nixlore.dev>
In-Reply-To: <156974@nixpkgs.nixlore.dev>
References: <156974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156974#issuecomment-1023322597
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ this would also fix invocation via the lib, using the `.so` module that gets patched here, but I'm not sure.  Reverting to the well tested state is certainly an option to consider, though that approach seems less clean to me.  (either is the same mass rebuild)

EDIT: or more precisely, I'd hope this addresses all methods of `unix_chkpwd` invocation except for directly running that (wrong) executable.
