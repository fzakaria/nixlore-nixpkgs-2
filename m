From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packagess Replace checkInputs with nativeCheckInputs
Date: Thu, 16 Feb 2023 07:59:47 +0000
Message-ID: <216310.c1432669687@nixpkgs.nixlore.dev>
In-Reply-To: <216310@nixpkgs.nixlore.dev>
References: <216310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216310#issuecomment-1432669687
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle we would want the test runners and hooks to be `nativeCheckInputs` and libraries under test to be `checkInputs`, the same as we do for regular tools and libraries when cross-compiling. However, consider e.g. `pytest`. The runner/hook need to be `nativeCheckInputs`, however, since the tests also import `pytest` we would want `pytest` to be a `checkInput` as well.

Before going here we probably need to work out how we're going to handle `PYTHONPATH`. For regular `PATH` we also have `HOST_PATH`. Maybe we need the same here, I don't know.
