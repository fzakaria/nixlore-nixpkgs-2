From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kubo: unmount on stop
Date: Fri, 03 Feb 2023 17:32:43 +0000
Message-ID: <213816.c1416184832@nixpkgs.nixlore.dev>
In-Reply-To: <213816@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816#issuecomment-1416184832
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that means, that the fuse functionality is no longer broken, right?
In that case you probably want to reenable the test: https://github.com/NixOS/nixpkgs/blob/2430a6c162adb675590244a4ef27f2c12b5910e2/nixos/tests/kubo.nix#L57-L59
You could also extend the test to kill the daemon process and then restart the systemd unit to see if it succeeds. The test should fail without the changes in this PR and succeed with them.
