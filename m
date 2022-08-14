From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use `services.self-deploy` ?
Date: Sun, 14 Aug 2022 19:31:04 +0000
Message-ID: <186686.c1214435874@nixpkgs.nixlore.dev>
In-Reply-To: <186686@nixpkgs.nixlore.dev>
References: <186686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186686#issuecomment-1214435874
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your case since you already have flakes set up in your dotfile repo, I suspect you'd be better served with [`system.autoUpgrade`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/auto-upgrade.nix) since it has flake support -- you should be able to configure it as follows:

```nix
{
  system.autoUpgrade = {
    enable = true;
    flake = "git+https://gitlab.com/pinage404/dotfiles.git?ref=main#pinage404-sabre15-nixos";
    # or use `rebootWindow`
    dates = "15:30";
  };
}
```

That said, if you still want to use `self-deploy`, then you should read this reply of mine on the discourse (and the linked blog post) as it's currently the only real documentation for it out there: https://discourse.nixos.org/t/how-to-use-services-self-deploy/20696/2?u=lambdadog

(Domen also mentions Cachix's new Deploy service if you want to check that out, but for most people `autoUpgrade` is all they should need I imagine)

**EDIT:** As a better explanation for the actual bug here, `self-deploy` is expecting to find a derivation, but it's finding a set and `nix-build` is finishing without actually creating the out-link (since nothing is built). The next command is running then expecting the out-link to be there.

Rather than fixing this I should really just go ahead and get on #158627
