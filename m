From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ruby_3_1: 3.1.2 -> 3.1.3, ruby_3_2: init at 3.2.1
Date: Thu, 09 Mar 2023 09:16:08 +0000
Message-ID: <218114.c1461628514@nixpkgs.nixlore.dev>
In-Reply-To: <218114@nixpkgs.nixlore.dev>
References: <218114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218114#issuecomment-1461628514
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a minor thing, but the `./do-not-update-gems-baseruby.patch` doesn't apply for ruby 3.2. The current state of ruby is that base ruby is only used for cross compilation, which fails due a leaked reference to `/build/`.

However... I thought I'd see if I could remove that reference to `/build/` and see what broke, and so far nothing has. It was [added in 2017](https://github.com/ruby/ruby/commit/42c6ef00afc0164a2ac11fc344a0b379e14fddf5) and seems to be related to running ruby tests. Since I don't know how sound it is, and I haven't sent it upstream, I don't know if you want to include this.

I've bundled these changes into a commit on top of this one at [thefloweringash/nixpkgs update-ruby](https://github.com/thefloweringash/nixpkgs/commits/update-ruby) (on master for testing without mass rebuilds).

With the tweaks, every combination of {aarch64-darwin, x86_64-linux, x86_64-linux->aarch64-linux} and {2.7, 3.0, 3.1, 3.2} and {jit-on,jit-off} builds _except_ x86_64-linux->aarch64-linux, 3.2, jit on.
