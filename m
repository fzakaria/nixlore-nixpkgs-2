From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Tue, 22 Aug 2023 20:09:49 +0000
Message-ID: <208037.c1688855654@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1688855654
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy with this being merged as long as `allowHibernation` remains default false. I'd also like to see its description updated, as this does not adequately explain the severity of the risk:

> Allow hibernation support, this may be a unsafe option depending on your setup. Make sure to NOT use Swap on ZFS.

There's no "may" about it. It *is unsafe*, even with this change, and no matter the setup. And the risk is not to any one pool; it's to all imported pools.
