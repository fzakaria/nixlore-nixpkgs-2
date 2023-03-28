From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: init at unstable-2023-04-07
Date: Tue, 28 Mar 2023 13:37:11 +0000
Message-ID: <210667.c1486905115@nixpkgs.nixlore.dev>
In-Reply-To: <210667@nixpkgs.nixlore.dev>
References: <210667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210667#issuecomment-1486905115
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I bumped it up to a more recent version and added the unstable updater. Thank you lilyinstarlight for the guidance and advice

So I think I didn't notice it was a Go module when I said that, you actually need to use nix-update (instead of `unstableGitUpdater`) so that the vendorHash gets updated too:

```
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```
