From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: Default to INFO logLevel (upstream default)
Date: Sun, 11 Oct 2020 16:19:37 +0000
Message-ID: <100255.c706729068@nixpkgs.nixlore.dev>
In-Reply-To: <100255@nixpkgs.nixlore.dev>
References: <100255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100255#issuecomment-706729068
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the bit about `fail2ban` from https://wiki.archlinux.org/index.php/fail2ban#Custom_SSH_jail which says:

> It may be necessary to set `LogLevel VERBOSE` in `/etc/ssh/sshd_config` to allow full fail2ban monitoring as otherwise password failures may not be logged correctly.

On the motivation of the change, I believe that following the OpenSSH upstream default should take precedence over making OpenSSH play well with fail2ban out-of-the-box.

If we instead concluded that we should keep a higher default SSH log level to benefit fail2ban, then we should document that in the sshd options.
