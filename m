From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add ssh-agent socket support in programs.ssh.startAgent
Date: Thu, 26 Nov 2026 01:13:49 +0000
Message-ID: <169155.r6067235166@nixpkgs.nixlore.dev>
In-Reply-To: <169155@nixpkgs.nixlore.dev>
References: <169155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169155#pullrequestreview-6067235166
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested b007f235 in a VM: `ssh-agent.socket` listens at login, the agent starts on the first `ssh-add` connection and holds keys, and after `systemctl --user stop ssh-agent.service` the next connection re-activates it. Not tested: a graphical session (`SSH_ASKPASS`), `agentTimeout` and `agentPKCS11Whitelist`.

Reviewed-by: randomizedcoder <randomizedcoder@users.noreply.github.com>
