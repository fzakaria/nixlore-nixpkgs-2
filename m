From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix cyclic dependency for Darwin cross-build
Date: Tue, 16 Jun 2020 11:42:17 +0000
Message-ID: <90526.c644710816@nixpkgs.nixlore.dev>
In-Reply-To: <90526@nixpkgs.nixlore.dev>
References: <90526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90526#issuecomment-644710816
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I was not. Sorry about that. It describes exactly the problem I was seeing: rpaths in the sanitizer libraries caused dependency cycles because they have been moved to a separate output.

With my patch, I get a working cross-compiler. But I am not sure if there is a better way to fix this, like reverting d9feea58aeded06aded50eee7e9d69ebe1086e7e.
