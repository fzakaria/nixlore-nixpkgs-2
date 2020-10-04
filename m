From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE "Switch User" menu item and lock screen button no longer present after systemd 246 update
Date: Sun, 04 Oct 2020 16:23:53 +0000
Message-ID: <98141.c703279754@nixpkgs.nixlore.dev>
In-Reply-To: <98141@nixpkgs.nixlore.dev>
References: <98141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98141#issuecomment-703279754
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just digged into this issue. The problem is coming from the `systemdentry` module of [plasma-workspace](https://invent.kde.org/plasma/plasma-workspace).

This applet was relying on the deprecated `kdisplaymanager` kde interface to detect the various entries (including switch user). As @ttuegel is suggesting in the previous message, `kdisplaymanager` is relying on the now hidden `CanMultiSession` property: https://invent.kde.org/plasma/plasma-workspace/-/blob/master/libkworkspace/kdisplaymanager.cpp#L622

This issue has been fixed upstream at [05414ed58d43d87d907326636faac53ae2e7bd60](https://invent.kde.org/plasma/plasma-workspace/-/commit/05414ed58d43d87d907326636faac53ae2e7bd60) which basically moves the `systemdentry` applet to the new `sessionmanagement` interface to detect the systemd entries.

The fix has been introduced to plasma-workspaces on the 17 of July. This patch is sadly absent from either plasma-workspace 5.18.5 (the one we're currently pinning) or the 5.18.6 version (the current 5.18 release). The fix is currently only available for the 5.19.90 plasma-workspace release.

To me, on the long term, it's clear we want to rely on this upstream fix to future proof the KDE<->systemd interface rather than patching our systemd derivation to force-expose a now defunct interface. However, as far as 20.09 is concerned, it's unclear to me what's the best course of action. I'm not really familiar enough with the KDE ecosystem to make a call here :/

So, as a TL;DR, 4 possible actions to fix this:

1. Apply @tteggel's patch suggestion on systemd. In that case I'd be in favor of doing that only on the stable branches and waiting to bump `plasma-workspace` for master. Let's not add more custom patch to our already heavily patched systemd derivation.
2. Bump plasma-workspace to `5.19.90` to benefit from the upstream fix. (Again, I'm not sure we can do that in such a short notice, it's up to the KDE maintainers to tell us whether this is realistic or not).
3. Patch our `plasma-workspace` derivation with [05414ed58d43d87d907326636faac53ae2e7bd60](https://invent.kde.org/plasma/plasma-workspace/-/commit/05414ed58d43d87d907326636faac53ae2e7bd60). This will require some manual intervention, the patch won't apply at all. The most relevant part to patch is the `b/applets/kicker/plugin/systementry.cpp` file.
4. Rollback to systemd 245.

Once we agree on the solution we want to pursue, I'm up to help on point 1 and 3. I'm sadly not familiar enough with KDE (I do not even use it) to be any help for point 2. Point 4 is my personal least favorite action here.

[Edit]: actually, I think we can easily apply the upstream patch to `plasma-workspaces`, rebuilding and testing that out locally.
