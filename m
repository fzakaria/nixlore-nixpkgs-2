From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildkite-agents: NixOS module fails if hostname is too long
Date: Sat, 21 May 2022 13:28:46 +0000
Message-ID: <173884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173884
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If the hostname of a machine is too long, the NixOS module for Buildkite agents fails because it creates usernames as `buildkite-agent-$hostname-$n` which ends up exceeding the 31 character limit.

There is an option `services.buildkite-agents.<name>.name` which is documented as being able to override this, but it seems like its value is never used so overriding the name is impossible.

I'm investigating why this is happening now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173884
