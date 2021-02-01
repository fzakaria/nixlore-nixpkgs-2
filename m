From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 87.0.4280.141 -> 88.0.4324.104
Date: Mon, 01 Feb 2021 13:13:47 +0000
Message-ID: <111340.c770847725@nixpkgs.nixlore.dev>
In-Reply-To: <111340@nixpkgs.nixlore.dev>
References: <111340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111340#issuecomment-770847725
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried building `ungoogled-chromium.override { enableWideVine = true; }` and it succeeds. It isn't pretty but let's give it a try for the lack of a better alternative.

@squalus btw I'm considering to handle `ungoogled-chromium` updates as well to get the security fixes ASAP but I could only test if the NixOS VM test (`nix-build nixos/tests/chromium.nix -A ungoogled`) succeeds. And I'd backport ungoogled-chromium security updates without additional testing because we're already testing Chromium on the unstable and stable channels as well as ungoogled-chromium on the unstable channel so the risks should be very low. You'd of course still remain the primary maintainer as I could only handle automatic updates that don't break the build. Does that sound good to you or would you rather handle all updates?
