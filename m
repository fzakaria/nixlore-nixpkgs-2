From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: run checks late
Date: Sun, 17 Oct 2021 01:21:36 +0000
Message-ID: <141933.c945031744@nixpkgs.nixlore.dev>
In-Reply-To: <141933@nixpkgs.nixlore.dev>
References: <141933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141933#issuecomment-945031744
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* This will definitely break packages which have made implicit assumptions about the ordering of phases.
* It is unintuitive IMO for installCheckPhase to happen before checkPhase 
* If this is python-specific, modifying global stdenv seems like too big a hammer

I would prefer something like https://github.com/NixOS/nixpkgs/issues/26400
