From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Relate import services to zfs-import.target instead of local-fs
Date: Mon, 05 Jun 2023 02:55:50 +0000
Message-ID: <227208.c1575961934@nixpkgs.nixlore.dev>
In-Reply-To: <227208@nixpkgs.nixlore.dev>
References: <227208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227208#issuecomment-1575961934
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased on nixos-unstable-small, and I've also added a commit that orders `zfs-import-${pool}.service` after `cryptsetup.target`, because otherwise the service can time out while waiting on the user to unlock a LUKS device. If desired, I can split that out into a separate PR. But it seemed close enough related to this one to me.
