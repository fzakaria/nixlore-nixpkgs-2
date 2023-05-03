From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 03 May 2023 20:57:06 +0000
Message-ID: <216245.c1533738239@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1533738239
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I looked into the code a bit more and if you ask me we'd have to replace the entire PAM stub written in C++ as it does various things which can cause undefined behavior in the process calling PAM. Just replacing it isn't too bad, but the problem is we can no longer have it call out to Python. Either the Python code needs to go or it needs to be moved into a separate daemon. This sadly makes the whole thing basically a rewrite.
