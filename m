From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix nested calls to extendDerivation
Date: Sat, 02 Oct 2021 15:02:34 +0000
Message-ID: <140051.r769501948@nixpkgs.nixlore.dev>
In-Reply-To: <140051@nixpkgs.nixlore.dev>
References: <140051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140051#pullrequestreview-769501948
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thinking about it, this makes a lot of sense. And it actually directly fixes an issue I ran into before:
```nix
{ pkgs, ... }: {

  # Before this PR, this was necessary to only install the terminfo output
  environment.systemPackages = [
    (pkgs.kitty.overrideAttrs (old: {
      meta = old.meta // {
        outputsToInstall = [ "terminfo" ];
      };
    }))
  ];

  # With this PR, this works, as one would expect!
  environment.systemPackages = [
    pkgs.kitty.terminfo
  ];
}
```

Verified this by checking the closure of a system built like this.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
