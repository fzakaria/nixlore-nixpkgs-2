From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Wed, 15 Sep 2021 00:34:31 +0000
Message-ID: <137870.c919607134@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#issuecomment-919607134
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what's going on here is that the aarch64-darwin SDK (which is based on a newer macOS SDK than the x86_64-darwin one) has an `iconv.h` header but no `iconv` library, so (a) this header issue "just works out" on aarch64, and (b) there's a bunch of other weird downstream issues of build systems detecting `iconv.h` and expecting an `iconv` library that isn't there.

I'm not sure what the correct resolution is; is `propagatedBuildInputs` usually used for header dependencies like this?
