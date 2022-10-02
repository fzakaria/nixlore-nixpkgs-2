From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs#poetry is broken at nixpkgs-unstable
Date: Sun, 02 Oct 2022 14:29:40 +0000
Message-ID: <193657.c1264657307@nixpkgs.nixlore.dev>
In-Reply-To: <193657@nixpkgs.nixlore.dev>
References: <193657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193657#issuecomment-1264657307
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like a huge number of packages including a bunch that have an enormous number of dependents need to have `setuptools` added to `nativeBuildInputs`. I just added `setuptools` to `pyparsing.nativeBuildInputs` and that allowed `pyparsing` to build successfully while also rebuilding things like `cmake`, `ninja`, and one of the llvm versions.
