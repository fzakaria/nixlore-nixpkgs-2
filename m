From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.15.1 -> 2.16
Date: Fri, 27 Aug 2021 14:22:58 +0000
Message-ID: <135710.c907241910@nixpkgs.nixlore.dev>
In-Reply-To: <135710@nixpkgs.nixlore.dev>
References: <135710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135710#issuecomment-907241910
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns Thanks for the follow-up and suggested updates. I think your approach has merit and may be what @SuperSandro2000 had in mind, but I have a couple of concerns:

1. A pull request for sqlite 3.36 is already pending. #135175. Updating ...sqlite/default.nix to support the -DSQLITE_ENABLE_DESERIALIZE build option would conflict with that pending update -- which would need to remove it. The suggested patch to all-packages.nix would need to be backed-out as part of #135175. Overall, it might be better to get sqlite 3.36 in master.
2. This situation, where fossil requires a more recent version of sqlite than is available in nixpkgs, is likely to recur in the future as fossil and sqlite are closely tied projects with fossil often requiring the latest features. For reference see the last paragraph here: https://fossil-scm.org/home/doc/trunk/www/backup.md.

Regarding the second point, it seems that some Linux distributions are using the embedded sqlite in fossil -- at least in some cases. In fact, it appears that some distributions check for whether their packaged sqlite versions are new enough and will fallback to using the sqlite included with fossil, if not. See: https://sources.debian.org/src/fossil/1:2.16-3/debian/rules/. It also appears that there is no runtime dependency on sqlite in the current Debian Stable package of fossil: https://packages.debian.org/bullseye/fossil. [I could be mistaken on this, I'm not a Debian expert]. OpenSUSE appears to take a similar approach to Debian. See the use of system_sqlite in: https://build.opensuse.org/package/view_file/openSUSE:Factory/fossil/fossil.spec?expand=1.

In any case, I'm not suggesting that an automatic switch between internal and external sqlite code is the best option for nixpkgs -- it seems unnecessarily complex. If a distribution is willing to use the internal sqlite in some scenarios, it seems potentially more robust to just always use it.

In summary, here are the options as I see them:
1. Incorporate this draft patch and use the internal sqlite supplied with fossil.
2. Incorporate your suggested patch and coordinate it with #135175.
3. Wait until sqlite 3.36 is in master, and just do a version bump on fossil, leaving the dependency on the distribution sqlite.
4. Update to fossil 2.15.2 for the time-being to get the security fix and use the existing distribution sqlite.

I lean towards option 1 for the reasons stated above, but I'm open to other suggestions. If you'd rather take the lead on this, I'm also happy to close this PR in favor of one that you open.
