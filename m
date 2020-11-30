From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cloud-init: fix the erroring out
Date: Mon, 30 Nov 2020 20:41:17 +0000
Message-ID: <105469.c736030410@nixpkgs.nixlore.dev>
In-Reply-To: <105469@nixpkgs.nixlore.dev>
References: <105469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105469#issuecomment-736030410
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would need to understand why it is flaky and then fix it.
I would first try to reproduce interactively (`nix-build -A the-test.driver`). If it is not possible to reproduce interactively, I would then try to put some `sleep` during the test to see if it solves the issue. If it solves the issue, I would then identify which component needs to be waited and then find a way to know when this component is actually ready.

I didn't really look at the failure, but it could be because the cloud-init process is still initializing while the test is already running.
