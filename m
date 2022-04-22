From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Fri, 22 Apr 2022 17:16:54 +0000
Message-ID: <109094.c1106709830@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-1106709830
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm playing around with some code changes and fixing some clippy warnings etc. What's the best way to test this? slightly_smiling_face

You want to build the `config.system.build.bootStage1.modulesClosure` attribute of a nixos configuration (with nixpkgs pointed to a checkout of this pr).
I then compare this with a build of the same attribute from the master branch, ideally there should be no differences apart from impurities introduced by the old approach.
