From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logging force pushes and branch/tag creations/removals (audit log)
Date: Sat, 08 May 2021 18:31:38 +0000
Message-ID: <122225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122225
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #118661 we decided to discourage direct pushes to master and release branches. The GitHub Action (#119859) also logs violations by linking them to the corresponding GitHub issue "to have a public and transparent log of all direct pushes" (https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-827380758).

Other things that we'd like to avoid are accidental (or even malicious) force pushes as well as branch/tag creations and deletions. It occasionally happens that Nixpkgs contributors accidentally create branches in NixOS/nixpkgs instead of their fork (a list of examples is at the bottom of https://github.com/NixOS/nixpkgs/issues/121589#issue-874511438) or that tags are accidentally pushed to or even deleted from NixOS/nixpkgs (e.g. [[Nix-dev] Wrong tags in nixpkgs](https://releases.nixos.org/nix-dev/2017-February/022904.html) and https://github.com/NixOS/nixpkgs/issues/108568#issuecomment-755272212).

Proper branch protection rules (#121589) can prevent all of these issues for branches but not for tags (https://github.com/isaacs/github/issues/1091). So it makes sense to implement both (for branches this audit log can also catch configuration mistakes/loopholes in our branch protection rules).

It is possible to implement this logging via a GitHub action that is executed for each push and parses the associated GitHub (webhook) event. A minimal PoC can be seen here: [audit-log.yml](https://github.com/primeos/nixpkgs/blob/fab60295e8fb9e7f1f2d79ed34e7f9bb9a886200/.github/workflows/audit-log.yml) (we'd have to parse `result.json` and add (e.g.) a comment to an issue if one of `"created", "deleted", "forced"` is `true`; there's also `pusher.name` to notify people and for force pushes it's even possible to get `before` and `after`: https://docs.github.com/en/developers/webhooks-and-events/webhook-events-and-payloads#push).
Maybe there's even an existing GitHub action for that.

Potentially interesting actions (not reviewed, have a broader scope, and should not be used - just to get a few ideas on what's possible):
- https://github.com/SvanBoxel/org-audit-action
- https://github.com/gr2m/github-organization-repository-auditing-action

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122225
