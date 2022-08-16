From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.nbconvert` build failure on x86_64-linux as of `a093c35b`
Date: Tue, 16 Aug 2022 19:52:33 +0000
Message-ID: <186871.c1217094032@nixpkgs.nixlore.dev>
In-Reply-To: <186871@nixpkgs.nixlore.dev>
References: <186871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186871#issuecomment-1217094032
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is due to https://github.com/NixOS/nixpkgs/commit/243053e521dc90b825a17bf5ee9f5dfe7f56af84. `mistune` was updated from 0.8.4 to 2.0.4, which doesn't satisfy `nbconvert`'s requirement of `mistune<2,>=0.8.1`.
