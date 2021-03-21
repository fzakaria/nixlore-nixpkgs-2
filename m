From: "lenzj" <lenzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] epkowa: add epson perfection v600 and v37/v370
Date: Sun, 21 Mar 2021 15:45:49 +0000
Message-ID: <117124.c803607327@nixpkgs.nixlore.dev>
In-Reply-To: <117124@nixpkgs.nixlore.dev>
References: <117124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117124#issuecomment-803607327
X-GitHub-Login: lenzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently Epson recently replaced their iscan-data tarball on their server at https://support.epson.net/linux/src/scanner/iscan/

old file: iscan-data_1.39.1-2.tar.gz
new file: iscan-data_1.39.2-1.tar.gz

~~As far as I can tell this happened in the last few days between my pull request #116812 to update master and this pull request #117124 to backport to 20.09.~~ It looks like it's been this way since 2020-07-22, so I'm assuming the second backup url at https://web.archive.org was being used.  The build failure from the bot above must be due to a temporary server issue at archive.org as I just checked now and it's working again.

Commit 9ea85b3 fixes this to use the new tarball on this 20.09 pull request.  I'm wondering whether it is better practice to close/cancel this 20.09 pull request, fix this on master, and then resubmit a backport, or fix it separately on both branches (20.09 and master)?
