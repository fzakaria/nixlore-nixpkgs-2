From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.markdown-it-py: use pythonImportsCheck instead of pytestImportsCheck
Date: Sat, 04 Sep 2021 19:55:22 +0000
Message-ID: <136646.c913031643@nixpkgs.nixlore.dev>
In-Reply-To: <136646@nixpkgs.nixlore.dev>
References: <136646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136646#issuecomment-913031643
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea why pytestImportsCheck doesn't error. Perhaps that should also be investigated?

In nix, setting attributes that are not used is not an error, since it can't be validated at nix expr compile time that the `foo = "bar";` variable won't be used by the underlying system. Here, it looks like this just gets ignored as a no-op, same as if it were a typo.

Thanks for the fix!
