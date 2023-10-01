From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Sun, 01 Oct 2023 00:58:16 +0000
Message-ID: <236729.c1741903618@nixpkgs.nixlore.dev>
In-Reply-To: <236729@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#issuecomment-1741903618
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do though share the concern about the permission delegation to ephemeral users ([#147559 (review)](https://github.com/NixOS/nixpkgs/pull/147559#pullrequestreview-887964206)). (Unfortunately) ZFS needs this to be done in a stateful manner, which is inherently conflicting DynamicUser. (Also unfortunately,) I don't think that the explanations in [#147559 (comment)](https://github.com/NixOS/nixpkgs/pull/147559#issuecomment-1046445837) are sufficient.

They're not. I checked my test system which has had several crashed when syncoid or sanoid services were running, and somehow two unknown dynamic UIDs were still allowed.

> Now, since ZFSs permissions (in this scenario) are only stateful in case of abrupt reboots, I could imagine a one-shot-at-boot service that removes all permissions issued to UIDs in systemd's dynamic UID range from all (potentially affected) datasets. If that seems too brute-force, one could also save the last-used UID in a custom (service and dataset specific) ZFS property and only remove permissions issued to that UID (on boot or next main unit start).

I've added `ExecStartPre=`s to each syncoid service, calling `zfs-unallow-unused-dynamic-users` on the relevant local datasets. That bash script parses the output of `zfs allow` to remove the permissions given to any unused dynamic users in the allow list (ie. users without a name and an UID in the range 61184…65519).

The same should be done for the sanoid service. But I think that's already enough to get your opinions on this solution. Thanks a lot to the both of you for your interest in this PR and insightful comments.
