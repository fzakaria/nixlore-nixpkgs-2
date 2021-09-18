From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: get rid of stdenv override, fix aarch64-darwin build
Date: Sat, 18 Sep 2021 14:37:46 +0000
Message-ID: <138424.c922306151@nixpkgs.nixlore.dev>
In-Reply-To: <138424@nixpkgs.nixlore.dev>
References: <138424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138424#issuecomment-922306151
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with sandboxing natively, skipped sandbox on x86_64-darwin arch (via Rosetta) because it takes painfully long time to finish.

Note: to get Rosetta working under Nix with `sandbox = true`, you need to configure following:
```nix
{
  nix.sandboxPaths = [
    "/private/var/db/oah" # aot files
    "/Library/Apple"      # rosetta runtime
  ];
}
```
