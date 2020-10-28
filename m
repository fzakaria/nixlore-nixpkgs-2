From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnvBubblewrap: fix whitespace with root directories
Date: Wed, 28 Oct 2020 21:02:19 +0000
Message-ID: <101967.c718206840@nixpkgs.nixlore.dev>
In-Reply-To: <101967@nixpkgs.nixlore.dev>
References: <101967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101967#issuecomment-718206840
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This commit doesn't change anything in bubblewrap but the userenv builder used by steam?
> Should change the attribute

This fixes the issue when root directories contain whitespace. If you look at the related issue, the directory `'/with space'`, would be passed as `--bind /with space /with space` to the bwrap command, but it is now correctly passed as `--bind '/with space' '/with space'`

steam is just one consumer, there's many other packages as well
