From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission leaks memory
Date: Tue, 20 Dec 2022 22:20:46 +0000
Message-ID: <207047.c1360393405@nixpkgs.nixlore.dev>
In-Reply-To: <207047@nixpkgs.nixlore.dev>
References: <207047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207047#issuecomment-1360393405
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe that patch is buggy.  I know neither their code nor openssl APIs, but e.g. on this place I'd expect additional `free(handle);` at a very quick glance:
https://salsa.debian.org/debian/transmission/-/blob/debian/3.00-2.1/debian/patches/openssl3-compat.patch#L71
(like it is a few lines below)
