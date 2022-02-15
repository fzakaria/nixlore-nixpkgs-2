From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insufficient identifier for ruby
Date: Tue, 15 Feb 2022 13:03:22 +0000
Message-ID: <160103.c1040246776@nixpkgs.nixlore.dev>
In-Reply-To: <160103@nixpkgs.nixlore.dev>
References: <160103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160103#issuecomment-1040246776
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't notice that before, but the binary cache contains the package built on Darwin 17 as well. It was a happy accident that it matched my upgrade path. However this means even installing Ruby on a new system gives you the wrong version.

The reproducer is shortened to: install ruby_2_7 (build rather than use binaries), check your `Gem::Platform.local` - it doesn't match your actual platform. (If you're on a higher system than 17)
