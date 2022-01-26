From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma/wayland: ssh-add: Could not open a connection to your authentication agent.
Date: Wed, 26 Jan 2022 21:01:10 +0000
Message-ID: <122865.c1022598216@nixpkgs.nixlore.dev>
In-Reply-To: <122865@nixpkgs.nixlore.dev>
References: <122865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122865#issuecomment-1022598216
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if something plasma-specific was fixed along the way but the final part of the problem turned out to be nu-shell. It does not source `/etc/profile`, which would define a number of important environment variables for bash, zsh and other semi-compatible shells. (nu has a completely different syntax so sourcing would not be possible anyway)

Manually defining `SSH_AUTH_SOCK="/run/user/1000/ssh-agent"` in the env section of your nu-shell config (replace 1000 with your local uid) works around the issue.
