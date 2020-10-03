From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssm-agent: remove bad user declaration
Date: Sat, 03 Oct 2020 23:57:43 +0000
Message-ID: <99518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99518
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The user declaration is wrong, so the module won't build.
The SSM agent was running as root, anyway. Current Amazon Linux 2
images run the ssm-agent process as root, so there's little point
creating an ssm-user and giving it NOPASSWD: sudo access.

Reopening of: #99053 
Supersedes: #99404

###### Things done

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99518
base-commit: 855ca3b8dd7a072acfad609acae86289b08d20e4
