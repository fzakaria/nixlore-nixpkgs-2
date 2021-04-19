From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ssh) authentication fails for root with empty password on netboot image
Date: Mon, 19 Apr 2021 13:03:56 +0000
Message-ID: <119710.c822450140@nixpkgs.nixlore.dev>
In-Reply-To: <119710@nixpkgs.nixlore.dev>
References: <119710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119710#issuecomment-822450140
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the way I ended up solving this was noticing that when I was applying `security.pam.services.ssh.allowNullPassword = true;`, I did it to `ssh` and not `sshd`. The `nullok` settings we'ren't showing up in the file, and I was scratching my head as to why. To my defense, it's called `services.openssh`, not `services.opensshd` :P
