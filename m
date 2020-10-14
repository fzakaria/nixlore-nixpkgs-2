From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stale bot: tune up a little
Date: Wed, 14 Oct 2020 01:01:58 +0000
Message-ID: <100460.patch.17228d24d495@nixpkgs.nixlore.dev>
In-Reply-To: <100460@nixpkgs.nixlore.dev>
References: <100460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100460/commits/17228d24d495c89ad13da4b060d1830e3996c964
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

180 days is quite a large threshold to indicate that an issue or PR is stale
As the authors of the stalebot put it:

> To some, a robot trying to close stale issues may seem inhospitable or offensive to contributors. But the alternative is to disrespect them by setting false expectations and implicitly ignoring their work. This app makes it explicit: if work is not progressing, then it's stale. A comment is all it takes to keep the conversation alive.

So what is stale? A conversation where nobody is interacting for 60 or 90 days, probably anyone would agree it's _is_ stale.

Let's remember: un-staleing just needs a comment.
---
 .github/stale.yml | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/.github/stale.yml b/.github/stale.yml
index 606d5637cc57..d3a402dbfaf6 100644
--- a/.github/stale.yml
+++ b/.github/stale.yml
@@ -1,6 +1,4 @@
 # Configuration for probot-stale - https://github.com/probot/stale
-# Number of days of inactivity before an issue becomes stale
-daysUntilStale: 180
 # Number of days of inactivity before a stale issue is closed
 daysUntilClose: false
 # Issues with these labels will never be considered stale
@@ -10,10 +8,12 @@ exemptLabels:
 staleLabel: "2.status: stale"
 # Comment to post when marking an issue as stale. Set to `false` to disable
 pulls:
+  # Number of days of inactivity before an issue becomes stale
+  daysUntilStale: 90
   markComment: |
     Hello, I'm a bot and I thank you in the name of the community for your contributions.
 
-    Nixpkgs is a busy repository, and unfortunately sometimes PRs get left behind for too long. Nevertheless, we'd like to help committers reach the PRs that are still important. This PR has had no activity for 180 days, and so I marked it as stale, but you can rest assured it will never be closed by a non-human.
+    Nixpkgs is a busy repository, and unfortunately sometimes PRs get left behind for too long. Nevertheless, we'd like to help committers reach the PRs that are still important. This PR has had no activity for 90 days, and so I marked it as stale, but you can rest assured it will never be closed by a non-human.
 
     If this is still important to you and you'd like to remove the stale label, we ask that you leave a comment. Your comment can be as simple as "still important to me".  But there's a bit more you can do:
 
@@ -26,10 +26,12 @@ pulls:
     Lastly, you can always ask for help at [our Discourse Forum](https://discourse.nixos.org/), or more specifically, [at this thread](https://discourse.nixos.org/t/prs-in-distress/3604) or at [#nixos' IRC channel](https://webchat.freenode.net/#nixos).
 
 issues:
+  # Number of days of inactivity before an issue becomes stale
+  daysUntilStale: 60
   markComment: |
     Hello, I'm a bot and I thank you in the name of the community for opening this issue.
 
-    To help our human contributors focus on the most-relevant reports, I check up on old issues to see if they're still relevant. This issue has had no activity for 180 days, and so I marked it as stale, but you can rest assured it will never be closed by a non-human.
+    To help our human contributors focus on the most-relevant reports, I check up on old issues to see if they're still relevant. This issue has had no activity for 60 days, and so I marked it as stale, but you can rest assured it will never be closed by a non-human.
 
     The community would appreciate your effort in checking if the issue is still valid. If it isn't, please close it.
 
