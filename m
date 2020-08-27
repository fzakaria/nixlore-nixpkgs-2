From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is the users module's belief that wheel users are privileged enough to change passwords based on an unchecked assumption that sudo is enabled?
Date: Thu, 27 Aug 2020 22:25:47 +0000
Message-ID: <95130.c682221706@nixpkgs.nixlore.dev>
In-Reply-To: <95130@nixpkgs.nixlore.dev>
References: <95130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95130#issuecomment-682221706
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think checking for sudo in the assertion would make sense. The assertion is mostly there to prevent someone from running nixos-rebuild on an empty config. Sudo is on by default I think, so it’s not likely to be a problem. There’s no guarantee wheel can become root either though.

But it’s probably worth checking for sudo as well as openssh here
