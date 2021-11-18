From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: use the count backend for quota plugin
Date: Thu, 18 Nov 2021 07:55:38 +0000
Message-ID: <141833.c972620543@nixpkgs.nixlore.dev>
In-Reply-To: <141833@nixpkgs.nixlore.dev>
References: <141833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141833#issuecomment-972620543
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien here is the dovecot count documentaiton: https://doc.dovecot.org/configuration_manual/quota/quota_count/?highlight=vsize
@symphorien Also, SNM doens't use this setting so, it would not be affected by this change.

I think we should add the recommanded `mail_vsize_bg_after_count = 100` settings as well.

Would be interesting to run `doveadm mailbox status -u user@domain vsize '*'` to see how time it takes to populate the index with vsize metadata?
