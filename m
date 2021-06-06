From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Run commands with pipefail set
Date: Sun, 06 Jun 2021 07:21:17 +0000
Message-ID: <125683.c855352434@nixpkgs.nixlore.dev>
In-Reply-To: <125683@nixpkgs.nixlore.dev>
References: <125683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125683#issuecomment-855352434
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, solving the `grep -q` issue was enough for all the test I ran, and I ran quite a few, focusing on those who make heavy use of piping. I think `curl` is an outlier here, where most programs don't error when the pipe is closed early. Considering that all or almost all `curl` commands I could find have the `-f` flag specified, the test authors seem to have assumed that `pipefail` was already in effect, as I did when I wrote some of them.
