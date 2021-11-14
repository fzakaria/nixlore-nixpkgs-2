From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: disable kernel compatibility checks
Date: Sun, 14 Nov 2021 10:21:55 +0000
Message-ID: <145485.c968263025@nixpkgs.nixlore.dev>
In-Reply-To: <145485@nixpkgs.nixlore.dev>
References: <145485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145485#issuecomment-968263025
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering how `zfsUnstable` is used (e.g. it points to stable 2.1 on 21.05 because `zfsStable` is still 2.0.5 which doesn't support newer kenrels) I disagree.

I disagree with this statement. The way I see `zfsUnstable` being used is that people who want to run the latest kernel are forced to switch to `zfsUnstable` for that support. However, upstream is often rather slow with marking their versions (including release candidates) as compatible with the latest kernel versions. This often results in a dilemma which we are in again right now, because Linux 5.15 has been released but there is no release or rc of OpenZFS that is marked as compatible with 5.15. By trying out it was discovered that the current ZFS 2.1.1 is probably compatible with 5.15 anyway, so it was proposed to just bump the version check https://github.com/NixOS/nixpkgs/pull/145458. In my opinion this is inconsequential and wrong, because now the compatibility check is complete bogus and the user is not even warned about it.
