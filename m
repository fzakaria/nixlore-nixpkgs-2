From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: init at 0.60
Date: Wed, 29 Sep 2021 14:19:37 +0000
Message-ID: <139453.c930223168@nixpkgs.nixlore.dev>
In-Reply-To: <139453@nixpkgs.nixlore.dev>
References: <139453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139453#issuecomment-930223168
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two small notes, but otherwise looks good to me:

- We usually use `installCheckPhase` rather than `checkPhase` for smoke tests like you have here, and custom phases should run the pre and post hooks, e.g. `runHook preInstallCheck`.

- [Arguments should be listed in the order they are used, with the exception of `lib,` which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)
