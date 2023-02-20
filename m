From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runCommand fails when using __structuredAttrs
Date: Mon, 20 Feb 2023 18:05:28 +0000
Message-ID: <213641.c1437388076@nixpkgs.nixlore.dev>
In-Reply-To: <213641@nixpkgs.nixlore.dev>
References: <213641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213641#issuecomment-1437388076
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up here because someone reported a slightly different message on matrix (`/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh: line 6: genericBuild: command not found` while rebuilding on NixOS) that sounds like it might also be caused by `$stdenv` being unset if `errexit` was enabled in the running script in your case but not in theirs.

That said, someone [suggested](https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$cdZ2o5bkqJQyk7wOhyMOlmaH9yj_gcHZt7vXhhdYEjA?via=nixos.org&via=matrix.org&via=tchncs.de) that they try verifying the store, and they eventually [reported](https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$UKCgdu-1ZIvw7cKbfXM143c5qAoQWHCcE--CKtgMoHo?via=nixos.org&via=matrix.org&via=tchncs.de) that repairing the store solved the problem for then.

I suspect this means their case isn't actually related to the issue here, but I decided to document it just in case it helps connect dots later.
