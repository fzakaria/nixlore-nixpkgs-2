From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-bower: Add runtime dependencies
Date: Wed, 10 Jan 2024 10:22:43 +0000
Message-ID: <163404.c1884569996@nixpkgs.nixlore.dev>
In-Reply-To: <163404@nixpkgs.nixlore.dev>
References: <163404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163404#issuecomment-1884569996
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged this PR in, feel free to highlight me on future notmuch-related issues. Sorry for this being stuck so long.

`sendmail` is probably ok to pick up from `$PATH` (people might want to use the one they configured), but hardcoding notmuch and false should be ok.

I personally favor using a hardcode-paths.patch file with @ markers, and then changing the patch with `substituteAll` over plain `substituteInPlace` calls for reliability (see `mysql-workbench` for an example). Maybe something for a future PR?
