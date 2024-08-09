From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Fri, 09 Aug 2024 12:29:06 +0000
Message-ID: <204713.c2277836766@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#issuecomment-2277836766
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rat's nest of udev rules and scripts

Well, the _good news_ is automatic scrubbing is just two systemd timer units and one bash script. Nothing complicated or particularly convoluted there. The straightforward approach is to install the bash script to the nix store and patch systemd services with the correct path. Or we could reimplement those units on the Nix side, they're extremely simple. Both are viable IMO, with different tradeoffs. Personally, I'm leaning to the former, as if something changes, it'll be easier to catch at build time.
