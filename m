From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] softether: update (including multiple security fix), multple module bug fixes, optional regional-lockout removing patch
Date: Thu, 03 Dec 2026 04:25:08 +0000
Message-ID: <248287.c7367620658@nixpkgs.nixlore.dev>
In-Reply-To: <248287@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287#issuecomment-7367620658
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebase: master already has 4.44-9807-rtm (3be419965d9a), which includes the CVE fixes, so the version bump can go; `remove-region-lock.patch` still applies to 4.44.
- Rebase: keep master's `ExecStart`/`ExecStop = "${cfg.dataDir}/<d>/<d> …"` (7444c53bce7d). With `${package}/bin/vpnserver` on master the service loops on `Unable to create /nix/store/…/vpnserver/.VPN-…` (VM test); with the dataDir path your tmpfiles symlinks work, including non-root `vpncmd`.
