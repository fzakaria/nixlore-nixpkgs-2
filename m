From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/ld-wrapper: Don't attempt to escape special characters
Date: Sat, 15 Apr 2023 09:30:16 +0000
Message-ID: <226166.c1509698620@nixpkgs.nixlore.dev>
In-Reply-To: <226166@nixpkgs.nixlore.dev>
References: <226166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226166#issuecomment-1509698620
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should just pass arguments as is without an extra expabsion, say as:

`@prog@ ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"})`

Or document the API of the way `nixpkgs` expects escaped arguments to be passed.
