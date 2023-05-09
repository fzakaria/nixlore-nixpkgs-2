From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity cannot use nvidia gpu.
Date: Tue, 09 May 2023 19:09:57 +0000
Message-ID: <230851.c1540751587@nixpkgs.nixlore.dev>
In-Reply-To: <230851@nixpkgs.nixlore.dev>
References: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851#issuecomment-1540751587
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I already forgot about this issue. Absolutely coincidentally, but maybe efforts such as https://github.com/NixOS/nixpkgs/pull/207061 might open up a way to implement this hack more reliably. Meanwhile, in my config I'm still abusing https://gist.github.com/SomeoneSerge/87363a5562eb6044309a9285ae18ce71

> Also, I created a conf file in /usr/local/etc/singularity/ as shown in the singularity docs, but it was not read.

You probably already have guessed, but singularity in nixpkgs is configured to read this config from the package-specific directory, rather than from the global `/etc`. You could in principle override this behaviour, but there maybe isn't much value in supporting that
