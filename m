From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: check go.sum is up-to-date
Date: Sat, 10 Oct 2020 13:11:06 +0000
Message-ID: <100013.c706547178@nixpkgs.nixlore.dev>
In-Reply-To: <100013@nixpkgs.nixlore.dev>
References: <100013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100013#issuecomment-706547178
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually when thinking about reproducibility, I don’t think it’s proper reproducible if we don’t check both go.mod and go.sum. 
I think “go mod vendor” will modify go.mod when necessary, when that happens, we got un-reproducible build. and go.mod only contains dependency’s git tag name rather than commit hash, so if some dependency maintainer force pushed a tag, we get non-reproducible build too.
I’ll make up some real test cases to verify them.

EDIT: I realize that we use vendorSha256 to ensure reproducibility, so it's actually fine. I'm closing this one, I can do the check in other scripts outside of nix-build.
