From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow '-p' option to be customized in fetchpatch
Date: Sat, 01 Apr 2023 22:47:04 +0000
Message-ID: <224259.c1493150306@nixpkgs.nixlore.dev>
In-Reply-To: <224259@nixpkgs.nixlore.dev>
References: <224259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224259#issuecomment-1493150306
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right @pennae!
But.. I didn't see a different sha256 at first. I had to add `name = "virglrenderer.patch";` to even get a different sha256 / build result (I was still using `stripLen = 2;` in this trail). Naturally the build failed, I added `stripLen = 1;` and to my surprise it kept failing (since my changes weren't taking effect) until I changed `name` variable to a different value. I was using `$ sudo nixos-rebuild switch` between my tests.

I can understand why it happens but this behavior is really misleading and frustrating 😞
