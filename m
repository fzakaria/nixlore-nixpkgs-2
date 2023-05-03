From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang won't build for bpf target
Date: Wed, 03 May 2023 05:32:16 +0000
Message-ID: <176128.c1532471776@nixpkgs.nixlore.dev>
In-Reply-To: <176128@nixpkgs.nixlore.dev>
References: <176128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176128#issuecomment-1532471776
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, usual makefiles for this kind of bpf programs will mix a bit of everything together (I stumbled upon this with https://github.com/anakryiko/retsnoop )

For a package like this I guess we could add an extra 'clang' wrapper that overrides this variable just for clang, but it's a bit of a kludge -- if we have to do this much I'd be more comfortable looking for `-target bpf` in arguments of the current clang wrapper.

I'm busy trying to debug something else, but if no other idea I'll come back to this in a few weeks with such a change to the wrapper; I was just mostly curious why this wouldn't have been the case a few months ago when this issue was current.
