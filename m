From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 20:29:44 +0000
Message-ID: <172583.c1124266553@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124266553
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with running the wrapper after build is that we probably want to allow command substitution, but we definitely don't want to run the commands during build, and we don't want to treat them as errors either.
