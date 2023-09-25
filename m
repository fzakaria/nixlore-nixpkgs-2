From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 14:06:17 +0000
Message-ID: <257229.c1733782450@nixpkgs.nixlore.dev>
In-Reply-To: <257229@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#issuecomment-1733782450
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @maralorn due to https://github.com/maralorn/nix-output-monitor (awesome tool!), which seem able to detect the phases already. (Via JSON output from Nix?)

Yes, with `--log-format internal-json` you'll get lines like:

```
@nix {"action":"result","fields":["fixupPhase"],"id":4452790164258821,"type":104}
```

and the type 104 is what `nom` ingests, see https://github.com/maralorn/nix-output-monitor/blob/6ca91b73f9e51b4486b3542c23d496f470026e2b/lib/NOM/Parser/JSON.hs#L115

I think this PR is intended to improve using `nix` without `nom`, and printing phases is helpful as such. So how is `nom` relevant?
