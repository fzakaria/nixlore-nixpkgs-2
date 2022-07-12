From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Tue, 12 Jul 2022 05:45:11 +0000
Message-ID: <179622.c1181340835@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1181340835
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am planning to merge this mid next week.

`go` still needs to be changed to point to `go_1_18` as part of this PR so `go` and `buildGo{Module,Package}` all use the same version.

These packages with broken modules on 1.18 still need to be fixed or pinned:

> Packages where the modules don't build with reasons that are not related to broken hashes: `alertmanager-bot deepsea exercism filtron git-hound gobetween httpdump kcli kfctl kubectl-doctor kubectl-evict-pod kubemqctl magnetico ncdns opensnitch opentelemetry-collector-contrib operator-sdk pam_ussh pg_featureserv photon-rss prometheus-nginxlog-exporter safe shadowfox shhgit ssb` ... `waitron wrap wuzz zfsbackup zrepl`

___

The `terraform-providers` changes in c3892557e9eb24d8aee3b4ddb33f333b26fcda9a can be dropped from this PR, I removed them as part of 77b2ff803d29a1d86b08333bf228fc751aad477e.
