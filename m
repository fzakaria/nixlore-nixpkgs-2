From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs stack uses different hpack than upstream binary release
Date: Thu, 13 Apr 2023 23:15:43 +0000
Message-ID: <223390.c1507720109@nixpkgs.nixlore.dev>
In-Reply-To: <223390@nixpkgs.nixlore.dev>
References: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390#issuecomment-1507720109
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the underlying problem in cbc30e4bbc341.  But we don't have any assurance that the same problem won't crop up again the next time Stack releases a new version.

I was leaving this issue open so that hopefully someone would send a PR adding some sort of test that the hpack version used by Stack in Nixpkgs is the same as the hpack version used by the upstream Stack release.

Although I don't have a good idea of how to write this test in such a way that we won't have to manually bump a version/URL/hash every time there is a new release of Stack, which is quite annoying.  It is the git-annex problem all over again.
