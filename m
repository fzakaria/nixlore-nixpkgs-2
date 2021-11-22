From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gitlab source, clean up
Date: Mon, 22 Nov 2021 02:43:30 +0000
Message-ID: <142236.c975020149@nixpkgs.nixlore.dev>
In-Reply-To: <142236@nixpkgs.nixlore.dev>
References: <142236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142236#issuecomment-975020149
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's also harder to verify release tarballs, because a minor version change (or different implementation) in any of the tools used to generate it will result in a different hash and make it impossible to compare your local release tarball with the one found upstream. 

This is true, but on the other hand, hashes of git-archive(1) tarballs
(used by GitHub and GitLab) can also change unexpectedly because of
software updates on their end, or export-subst (a horrible git
misfeature).

I do think that building from Git instead of release tarballs might be a
good practice to adopt, but as I've said before, we shouldn't be
adopting it piecemeal and should make a concious decision to do so, with
a policy that can be applied as uniform
