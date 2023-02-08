From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide sshd hardening profile/settings
Date: Wed, 08 Feb 2023 22:58:30 +0000
Message-ID: <193407.c1423348195@nixpkgs.nixlore.dev>
In-Reply-To: <193407@nixpkgs.nixlore.dev>
References: <193407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193407#issuecomment-1423348195
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll use this issue to collect my notes on ssh options renaming: 
- doesnt make sense to rename listenAddress as they follow a nix submodule syntax
- [ ] the authorizedKeysCommand could be easily removed https://github.com/NixOS/nixpkgs/pull/215397
- banner could be removed as well but it's low maintainance so let's keep it
- settings.Port would have table type and this would not sit well with API since in sshd config "Port" can accept only one number (but you can write several lines of "Port X")
- [ ] AuthorizedKeysFile should be migrated
