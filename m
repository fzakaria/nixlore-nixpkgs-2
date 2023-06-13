From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: unity account signup fails when firewall is enabled
Date: Tue, 13 Jun 2023 18:01:52 +0000
Message-ID: <223127.c1589789995@nixpkgs.nixlore.dev>
In-Reply-To: <223127@nixpkgs.nixlore.dev>
References: <223127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223127#issuecomment-1589789995
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I wonder if this is because `xdg-utils` is in `multiPkgs` and not `targetPkgs`. This would mean it might not be able to use `xdg-open` if your desktop doesn't come with it. Can you try overriding the `extraPkgs` arg with `xdg-utils`, ie
```nix
(pkgs.unityhub.override {
  extraPkgs = pkgs: with pkgs; [
    xdg-utils
  ];
})
```

If this solves the issue, I'll move `xdg-utils` from `multiPkgs` to `targetPkgs`.
