From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: remove write permissions for unpacked files
Date: Thu, 26 Nov 2020 20:50:03 +0000
Message-ID: <102114.c734473491@nixpkgs.nixlore.dev>
In-Reply-To: <102114@nixpkgs.nixlore.dev>
References: <102114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102114#issuecomment-734473491
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you fix the merge conflict?

Yep, thank you. I just submitted a fix now.

> Can someone clarify if this does not break anything?

Anything that currently builds with `fetchzip` doesn't have write permissions set, so this change makes no difference to anything that built succesfully before. This only affects zips that have write permissions set, which previously failed to build without patching.

I've tested this change on a few projects, including all the projects that previously needed to be patched, but I'm not sure of a good way to test everything other than setting all hashes passed to fetchzip to something invalid and then redownloading everything.

Even if it did change the hash, which it definitely shouldn't, the previous hash would be cached and would be used instead.
