From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyMinimal: don't reference stdenv.cc
Date: Sun, 07 Jun 2020 14:24:58 +0000
Message-ID: <89726.c640226713@nixpkgs.nixlore.dev>
In-Reply-To: <89726@nixpkgs.nixlore.dev>
References: <89726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89726#issuecomment-640226713
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I notice that `removeReferenceToCC` is `true` by default and that's why so many path changes were detected. I think the intention of this flag was a bit different then what I originally presumed - it intended only to remove the cflags given to the compiler, found in `$out/lib/libruby*.so`, for the default `ruby` build.

I'm not sure what to do now. `removeReferenceToCC` doesn't remove all references as one might expected and removing the reference at `rbconfig.rb` would probably break some gems that depend on this feature? If the answer is yes, here's a proposal:

- Remove the `removeReferenceToCC` flag completely, because we can't truly remove remove all cc references if there are gems that require this feature.
- Remove references to `cc` only if `JitSupport` is `false` - both in `libruby.so` and in `rbconfig.rb`.
