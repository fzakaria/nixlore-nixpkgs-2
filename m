From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse reverts notification email every time
Date: Fri, 01 Oct 2021 04:45:08 +0000
Message-ID: <140114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140114
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Every time I rebuild my server, the notification email got reset back to `noreply@mydomain.org`.
I searched around and found the root cause of the issue being https://github.com/discourse/discourse/blob/main/db/fixtures/990_settings.rb
Discourse uses `site_settings.yml` as default for options, whereas the discourse module in nixpkgs use it as the final configuration.
And that database fixture then revert the setting back on every deployment.
I can confirm removing that fixture fixes this issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `notificationEmailAddress` and deploy

### Expected behavior
notification email address doesn't change.

### Notify maintainers
@talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140114
