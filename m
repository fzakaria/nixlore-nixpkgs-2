From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.85.1 -> 1.85.2
Date: Thu, 08 Jun 2023 18:14:52 +0000
Message-ID: <236684.c1583122381@nixpkgs.nixlore.dev>
In-Reply-To: <236684@nixpkgs.nixlore.dev>
References: <236684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236684#issuecomment-1583122381
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to the following commit, which was introduced in 1.85.1. So already broken on master and all release branches. Seems to be racy. https://github.com/matrix-org/synapse/issues/15671
```
a701c089fa2a345243985a765506a52b50e50963 is the first bad commit
commit a701c089fa2a345243985a765506a52b50e50963
Author: Erik Johnston <erik@matrix.org>
Date:   Wed Jun 7 10:50:32 2023 +0100

    Fix schema delta error in 1.85 (#15738)
    
    There appears to be a race where you can end up with entries in
    `event_push_summary` with both a `NULL` and `main` thread ID.
    
    Fixes #15736
    
    Introduced in #15597

 changelog.d/15738.bugfix                                          | 1 +
 .../schema/main/delta/77/05thread_notifications_backfill.sql      | 8 ++++++++
 2 files changed, 9 insertions(+)
 create mode 100644 changelog.d/15738.bugfix
