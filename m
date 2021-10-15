From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Always restart gitlab.service
Date: Fri, 15 Oct 2021 17:22:33 +0000
Message-ID: <117261.c944469458@nixpkgs.nixlore.dev>
In-Reply-To: <117261@nixpkgs.nixlore.dev>
References: <117261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117261#issuecomment-944469458
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I have identified the cause of the restart behavior we were seeing on gitlab.haskell.org: `log-rotate` was sending SIGHUP to Puma, presumably to force it to reopen the its log files. I suspect it rather caused it to terminate.
