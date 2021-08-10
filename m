From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Tue, 10 Aug 2021 10:44:56 +0000
Message-ID: <131118.c895925179@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-895925179
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu Did you revert the changes from this PR to the syncoid module as well? Just to make sure.

Yes. The issue appears to be with `zfs receive` exiting with exit code `1` on success when started under unprivileged user. I don't know what's going on, since there are no error messages. I had to switch to `root` account to make this go away.
