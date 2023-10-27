From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Fri, 27 Oct 2023 11:33:17 +0000
Message-ID: <132646.c1782759215@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-1782759215
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have a VM test for this?

The reproduce steps from https://github.com/NixOS/nixpkgs/issues/132646#issue-960221270 are sufficient to trigger the bug.

The test still fails when `services.resolved.enable = true;` is added. Adding `services.nscd.enableNsncd = false;` also does not fix the issue (tested on master c05811cfed793c83e1b2d431384f13d64ffdfc13).
