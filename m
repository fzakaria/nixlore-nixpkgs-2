From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Fri, 26 May 2023 21:52:46 +0000
Message-ID: <208037.c1564997173@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1564997173
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is the right approach. But I do think hibernation should still be disabled by default with zfs. While the zfs devs *believe* the issues are resolved as long as you don't import before resuming, this is very untested and they all seem to agree that it should be used with caution.

We also need a fix for systemd stage 1, though as of very recent systemd versions that should be as simple as adding `after = ["local-fs-pre.target"];`
