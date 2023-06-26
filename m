From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: Support darwin
Date: Mon, 26 Jun 2023 05:24:19 +0000
Message-ID: <239600.c1606674682@nixpkgs.nixlore.dev>
In-Reply-To: <239600@nixpkgs.nixlore.dev>
References: <239600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239600#issuecomment-1606674682
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds, but I run into the following issue when I try to run it.
> 
> ```
> [nix-shell:~/.../nixpkgs-review/pr-239600-1]$ moonlight 
> Redirecting log output to /tmp/Moonlight-1687751691.log
> Assertion failed: (NSViewIsCurrentlyBuildingLayerTreeForDisplay() != currentlyBuildingLayerTree), function NSViewSetCurrentlyBuildingLayerTreeForDisplay, file NSView.m, line 12783.
> Trace/BPT trap: 5
> ```

Works for me on MacBook Pro M1, macOS 13.3.1:

```
cd ~/src/nixpkgs
nix build -f . moonlight-qt
./result/bin/moonlight
```

I've previously install and uninstall Moonlight using homebrew, but I don't think it's related.
