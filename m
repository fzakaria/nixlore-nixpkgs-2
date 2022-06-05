From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: make toPythonApplication pure
Date: Sun, 05 Jun 2022 06:48:33 +0000
Message-ID: <176323.r995980739@nixpkgs.nixlore.dev>
In-Reply-To: <176323@nixpkgs.nixlore.dev>
References: <176323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176323#pullrequestreview-995980739
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This overrides a derivation, and sets the `setupHook = null;` in that one. This is only applicable for applications setting setup hooks. My understanding is you want to get rid of `PYTHONPATH`. That is set by the Python `setupHook`, which we should not propagate (or simply not propagate the interpreter).
