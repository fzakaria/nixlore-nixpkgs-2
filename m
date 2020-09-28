From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop: Needs libwebrtc for video calls (or crashes)
Date: Mon, 28 Sep 2020 09:51:46 +0000
Message-ID: <98994.c699904366@nixpkgs.nixlore.dev>
In-Reply-To: <98994@nixpkgs.nixlore.dev>
References: <98994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98994#issuecomment-699904366
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunately to be expected. It shouldn't crash (I assume upstream didn't test that code path) but due to our lack of `libwebrtc` we don't support video calls.

If someone is interested in that feature we'd need to figure out how to package Telegram-Desktop's version of `libwebrtc` for Nixpkgs but it will likely be a huge PITA (beware!). Upstream doesn't make packaging easy (`libwebrtc` is a mess similar to Chromium) and our build sandboxing will likely cause most of the pain. I can try to help if someone is interested.

Arch already successfully packaged `libwebrtc` and we may reuse their work (which should help a lot to get started):
- https://github.com/archlinux/svntogit-community/commits/packages/libwebrtc/trunk
- https://github.com/archlinux/svntogit-community/commit/824fc94f41a9a05ff73f53bcf00c212136179cdf#diff-8d0411b338c83cd8cd8ad9d9db127101
