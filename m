From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Tue, 13 Jun 2023 11:17:39 +0000
Message-ID: <236407.c1589095128@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#issuecomment-1589095128
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this doesn't really fit into nixpkgs:

* you'll need frequent updates from the crates.io index (i.e. this has to be bumped manually and then backported and most people will have to wait until this appears in the channels and then this is... pretty outdated again.
* you're performing IFD here which means that the first steps happen single-threaded in the evaluator. and re-downloading the index there will slow down evaluations even more.

I acknowledge though that some people might still find this useful, but this rather belongs into an external flake e.g..

Hence :-1: from me.
