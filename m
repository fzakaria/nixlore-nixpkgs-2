From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 04 Jun 2022 11:08:49 +0000
Message-ID: <176146.c1146589521@nixpkgs.nixlore.dev>
In-Reply-To: <176146@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#issuecomment-1146589521
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This fits all the requirements expressed in #175586 at this point, with the exception of @edolstra's dislike of `mdDoc`, although that was in conjunction with pandoc.

I suppose another potential complaint is that we're using a markdown processor, `mistune`, that isn't the one used for the rest of the manual, and isn't the one used in the Nix (package) manual either. It [is](https://github.com/lepture/mistune/blob/master/docs/index.rst) "compatible with sane CommonMark rules."
We may want to review the [plugins](https://github.com/lepture/mistune/blob/master/docs/plugins.rst) but otherwise it seems we're good.
If someone can find a good reason to switch to a different markdown processor, they are free to do so during or after this PR, but that should not block migration progress.

The implementation looks ok so far. Will give this a try later.

Looks like we can finally complete the markdown migration! :tada:

-----

> the difference between `<filename>` and `<literal>` isn't easy to represent in markdown

tl;dr not a problem.
I am not aware of anything that uses this information. The only potential use I can think of is producing links somehow, but it doesn't really hold enough information to produce such links. If we want links, we should just add links.
