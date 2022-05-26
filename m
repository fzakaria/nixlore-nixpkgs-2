From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Thu, 26 May 2022 22:55:58 +0000
Message-ID: <122472.c1139126362@nixpkgs.nixlore.dev>
In-Reply-To: <122472@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#issuecomment-1139126362
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging in a little more, the problem appears to be related to the fact that even though `tk` uses the packaging logic described above, when `perl Makefile.pl` is called during the build phase of that perl package, when perl calls out to `tclsh`, THAT binary doesn’t appear to have access to `tk`. The solution may involve modifying the perl package’s build phase to address that.
