From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s doesn't work with unified cgroups and the docker runtime
Date: Wed, 03 Feb 2021 23:30:22 +0000
Message-ID: <111835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111835
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

nixpkgs has moved to unified cgroups (woo :tada:) as of recently (https://github.com/NixOS/nixpkgs/issues/73800).

Unfortunately, k3s fails to start correctly with unified cgroups without https://github.com/k3s-io/k3s/pull/2844, which isn't included in a release yet.

Until that lands in a release and nixpkgs is updated, it can be worked around by setting `systemd.enableUnifiedCgroupHierarchy = false;`

I intend to work on fixing this; I'll drop any notes along the way in this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111835
