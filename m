From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Sun, 05 Mar 2023 10:29:04 +0000
Message-ID: <219352.c1455050413@nixpkgs.nixlore.dev>
In-Reply-To: <219352@nixpkgs.nixlore.dev>
References: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352#issuecomment-1455050413
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but ugly

It's the way we do it though.

I suppose it's unexpected that `succeed` returns its stdout as a python string. We could add a method that only executes and checks the exit code, and then we could rename `succeed` to `readStdout`, with a deprecation warning that mentions both new method names.
