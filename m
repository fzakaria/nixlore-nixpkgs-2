From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Tue, 19 Sep 2023 09:24:26 +0000
Message-ID: <236729.r1632492953@nixpkgs.nixlore.dev>
In-Reply-To: <236729@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#pullrequestreview-1632492953
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was directed here from/by https://github.com/NixOS/nixpkgs/pull/208121#issuecomment-1724570209 (thanks!).

Generally, I am a big fan of statelessness (and thus DynamicUser, etc).
I do though share the concern about the permission delegation to ephemeral users (https://github.com/NixOS/nixpkgs/pull/147559#pullrequestreview-887964206). (Unfortunately) ZFS needs this to be done in a stateful manner, which is inherently conflicting DynamicUser.
(Also unfortunately,) I don't think that the explanations in https://github.com/NixOS/nixpkgs/pull/147559#issuecomment-1046445837 are sufficient.
Systemd usually picking the same same UID for the same user is (as far as I can tell) _entirely_ implementation detail. The hashing stuff quite clearly is, and also the StateDirectory stuff is only to ensure that the service is able to access that directory. There are other ways to ensure that (dynamic filesystem UID remapping), and systemd might change to completely random UIDs in the future (without breaking any promised APIs). And (if not already) I could quite imagine that systemd will allow any system user to define and spawn DynamicUser units, giving them a decent chance to acquire a previously used ID.

Now, since ZFSs permissions (in this scenario) are only stateful in case of abrupt reboots, I could imagine a one-shot-at-boot service that removes all permissions issued to UIDs in systemd's dynamic UID range from all (potentially affected) datasets.
If that seems too brute-force, one could also save the last-used UID in a custom (service and dataset specific) ZFS property and only remove permissions issued to that UID (on boot or next main unit start).
