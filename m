From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Sun, 01 May 2022 01:00:25 +0000
Message-ID: <170828.c1114087493@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1114087493
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't worry about the complaining-about-missing-things - it seems to sensibly skip (or ignore the results) of any tests it can't setup correctly. It's purely the `test 1453... exit FAILED` message that's interesting here (though clearly not very useful). It doesn't print anything immediately afterward does it?

Anyway, if it fails on the sandboxed build we should probably skip that test on darwin. FWIW most darwin users run without the sandbox because it's so broken. Hydra doesn't even build with the sandbox enabled on darwin.
