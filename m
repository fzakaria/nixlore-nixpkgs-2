From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] DCGM: 3.1.8 -> 3.2.5
Date: Mon, 09 Oct 2023 20:48:18 +0000
Message-ID: <260056.c1753818655@nixpkgs.nixlore.dev>
In-Reply-To: <260056@nixpkgs.nixlore.dev>
References: <260056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260056#issuecomment-1753818655
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the dcgm version is embedded in the version of dcgm-exporter, perhaps it would be an idea to add a test to dcgm-exporter that verifies the dcgm version it uses matches that version?

Maybe something like:
```nix
testDcgmVersion = testers.testVersion {
  package = dcgm;
  version = lib.elem (lib.splitString "-" version) 0;
  command = "dcgmi -v";
};
```

Then importing that test for `dcgm` as well will cause test failure if either is updated without the other.
