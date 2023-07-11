From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] go: upgrade bootstrap to 1.18
Date: Tue, 11 Jul 2023 01:21:33 +0000
Message-ID: <241776.c1629951876@nixpkgs.nixlore.dev>
In-Reply-To: <241776@nixpkgs.nixlore.dev>
References: <241776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241776#issuecomment-1629951876
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the result of a recent  (wink wink, nudge nudge https://github.com/NixOS/nixpkgs/pull/242640)  `govulncheck` run:
```
qbit@europa[0]:~/src/xin(main); ./result/bin/govulncheck -mode=binary $(which go)
govulncheck is an experimental tool. Share feedback at https://go.dev/s/govulncheck-feedback.

Using govulncheck@v0.0.0 with vulnerability data from https://vuln.go.dev (last modified 2023-07-06 20:13:13 +0000 UTC).

Scanning your binary for known vulnerabilities...

qbit@europa[0]:~/src/xin(main); 
```

> As for why 1.18 that is the minimum version still supported on Nix and recently EOLed so that major version wont be updating often. (Different from 1.19/1.20 still receiving patch releases)

Others can correct me if I am wrong - but the bootstrap stuff is outside of the EOL constraints because you always need to be able to bootstrap (that's why 1.4 release will never go away).

I am not terribly opposed to this going in - biggest concern I have is that it will cause build churn for no real benefit. Other than that, I build stable versions of Go using tip pretty frequently (for weird OSs) without issue. Shrug :D
