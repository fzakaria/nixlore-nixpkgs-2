From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Tue, 23 Jun 2020 21:59:05 +0000
Message-ID: <91347.c648449984@nixpkgs.nixlore.dev>
In-Reply-To: <91347@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#issuecomment-648449984
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only concern is that this will change behavior of the existing stack. At work for instance, we do not provide a CC and count on it coming with the Go compiler. With this change, on Darwin it will use the Darwin specific compiler and on Linux (specifically NixOS) it will no longer work because no CC can be found right? What's the motivation of doing it this way instead of #90592?
