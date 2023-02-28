From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Acme kills system build if it needs to renew certs and then refuses to renew with onlySSL option.
Date: Tue, 28 Feb 2023 13:20:15 +0000
Message-ID: <215124.c1448170162@nixpkgs.nixlore.dev>
In-Reply-To: <215124@nixpkgs.nixlore.dev>
References: <215124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215124#issuecomment-1448170162
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the title now suggests, it seems that the issue is that the .well-known directories aren't being exposed via http (which is what acme expects) if the onlySSL option is on (which is what I want for my actual websites). Shouldn't this be an exception or something? Having onlySSL on always breaks the rebuild until it's turned off, the system rebuilt to refresh the certs and turned back on, and the system can only then rebuild properly.
