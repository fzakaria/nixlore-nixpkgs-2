From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Run commands with pipefail set
Date: Sat, 05 Jun 2021 14:44:14 +0000
Message-ID: <125683.c855250060@nixpkgs.nixlore.dev>
In-Reply-To: <125683@nixpkgs.nixlore.dev>
References: <125683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125683#issuecomment-855250060
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run lots of tests now and the problem I encountered was that when `grep -q` is used with `curl`, it closes the pipe early, which `curl` doesn't handle gracefully, but exits with an error, failing the pipeline. To fix this, I've simply removed the `-q` flag from `grep` where it's used with `curl`.
