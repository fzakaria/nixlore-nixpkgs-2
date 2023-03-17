From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eludris: init at 0.3.3
Date: Fri, 17 Mar 2023 22:40:20 +0000
Message-ID: <220556.c1474477976@nixpkgs.nixlore.dev>
In-Reply-To: <220556@nixpkgs.nixlore.dev>
References: <220556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220556#issuecomment-1474477976
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you need something like
```nix
eludris = callPackage ../tools/misc/eludris {
  inherit (darwin.apple_sdk.frameworks) Security;
};
```
in `pkgs/top-level/all-packages.nix`.
