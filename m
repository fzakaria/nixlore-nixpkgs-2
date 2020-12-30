From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ppx_deriving incompatible with dune 2
Date: Wed, 30 Dec 2020 22:55:11 +0000
Message-ID: <106907.c752782663@nixpkgs.nixlore.dev>
In-Reply-To: <106907@nixpkgs.nixlore.dev>
References: <106907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106907#issuecomment-752782663
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because our `ppx_deriving` is too old. We currently have 4.5, but the new dune meta information seems to only be properly generated for 5.0 and above.

I've tested your project with an upgraded version of `ppx_deriving` and dune 2 and it works just fine.

I'll try and see whether I can make my local branch into an update, but I'm a bit scared to see what it all breaks, since the whole development in the ppx department recently tends to just break everything (we are having trouble with updating ocaml-migrate-parsetree and ppxlib).
