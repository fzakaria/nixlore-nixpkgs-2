From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certbot: 1.12.0 -> 1.13.0
Date: Fri, 02 Apr 2021 18:05:36 +0000
Message-ID: <117734.c812645223@nixpkgs.nixlore.dev>
In-Reply-To: <117734@nixpkgs.nixlore.dev>
References: <117734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117734#issuecomment-812645223
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `simp_le` was implicitly depending on `mock` being injected from here (via `propagatedBuildInputs`) and now it's been removed here, it's failing. Probably need to add it explicitly to `simp_le`'s `buildInputs`, or patch it out and add it to its `checkInputs`.
