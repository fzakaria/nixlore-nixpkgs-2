From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix missing port if advertiseAddress specified
Date: Wed, 25 Nov 2026 16:37:44 +0000
Message-ID: <99226.c7168283865@nixpkgs.nixlore.dev>
In-Reply-To: <99226@nixpkgs.nixlore.dev>
References: <99226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99226#issuecomment-7168283865
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Still reproducible on master: `advertiseAddress = "10.0.0.1"` with `securePort = 1234` gives `apiserverAddress = "https://10.0.0.1"`; the rebased fix gives `"https://10.0.0.1:1234"`.
- The shared Kubernetes test fixture uses port 443, so it does not exercise the missing-port case.
