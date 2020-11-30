From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotify-server NixOS test fails
Date: Mon, 30 Nov 2020 22:54:32 +0000
Message-ID: <105472.c736104495@nixpkgs.nixlore.dev>
In-Reply-To: <105472@nixpkgs.nixlore.dev>
References: <105472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105472#issuecomment-736104495
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it can be seen in the test, the UI isn't delivered without my fix: https://nix-cache.s3.amazonaws.com/log/hfp74wrmaigggcn7svwfzcqzn72802zl-vm-test-run-gotify-server.drv

The issue occurs outside of the test as well (the failing assertion was written by me on purpose in the past to make sure that the UI actually works). During a `git bisect` I identified the addition of `-trimpath` to be the issue.
