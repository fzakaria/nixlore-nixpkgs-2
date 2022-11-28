From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 28 Nov 2022 14:57:43 +0000
Message-ID: <201859.c1329248765@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1329248765
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/203428 merged, I would like to argue that it should be easier to keep up with security issues in Python 2.7, since we can leave it to ActiveState (that has an incentive to do it since they have paid customers).

I still want to see some kinda of deprecation in Python 2 happening here in nixpkgs, mainly because we should be removing it from everywhere it makes sense. But I would like to see this being soft-deprecated instead of using `meta.knownVulnerabilities`, at least for one cycle (that is, 23.05).

I would argue that using `lib.warn` should be enough, because people will start to complain that they're seeing warns about Python 2 being deprecated once they switch their configuration to the updated version, IHMO.
