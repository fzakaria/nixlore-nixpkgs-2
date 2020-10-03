From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: configure mailboxes for all processes
Date: Sat, 03 Oct 2020 11:07:20 +0000
Message-ID: <93201.c703086353@nixpkgs.nixlore.dev>
In-Reply-To: <93201@nixpkgs.nixlore.dev>
References: <93201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93201#issuecomment-703086353
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If some part of the configuration is enclosed in `protocol imap` it will only be read by processes which deal with imap.
So indexing process won't read them. But one can exclude folders from being index by spcialuse. If the special use is enclosed in `protocol imap` it will be as if no folder has any special use flag, which precludes the configuration from working properly.
