From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 15 Apr 2024 19:02:23 +0000
Message-ID: <224881.c2057607701@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#issuecomment-2057607701
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the failure on x86_64-linux ~expected?

Looks like the error is in a test for a dnsmasq exporter for prometheus. I think the test is running because the dnsmasq module was modified as part of the PR.

I ran the test with `nix build .#dnsmasq.tests.prometheus-exporter` on the master branch and hit the same error with the sandbox enabled, but no error with the sandbox disabled. Looks like a sandboxing issue.

Since it's currently failing on master it doesn't seem to be this PR's fault
