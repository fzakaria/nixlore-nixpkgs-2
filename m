From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel AX210 family (Framework Laptop wifi) regression between kernel 6.4.15 and 6.5.1
Date: Wed, 01 Nov 2023 14:07:22 +0000
Message-ID: <255288.c1789020035@nixpkgs.nixlore.dev>
In-Reply-To: <255288@nixpkgs.nixlore.dev>
References: <255288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255288#issuecomment-1789020035
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who wants to just pull the latest `linux-firmware`, here is an overlay for it: 
```nix
final: prev: {
  # https://nixpk.gs/pr-tracker.html?pr=264420
  linux-firmware = prev.linux-firmware.overrideAttrs {
    version = "20231030";
    src = final.fetchzip {
      url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/snapshot/linux-firmware-20231030.tar.gz";
      hash = "sha256-ocqikHJfvs4gWqnBeLgSnXHzUTPi8l8cSfNarhD8G3w=";
    };
    outputHash = "sha256-vaMYuAqkkuyY+bAxAe0uAokWZ7HlaR62UTu4L8yOofs=";
  };
}
```

Yeah, I think this can be closed, unless we want to wait until it hits `nixos-unstable`/`nixpkgs-unstable`, which is probably unnecessary.
