From: "cschmatzler" <cschmatzler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode Segmentation fault after update
Date: Wed, 09 Sep 2020 19:38:47 +0000
Message-ID: <97443.c689774761@nixpkgs.nixlore.dev>
In-Reply-To: <97443@nixpkgs.nixlore.dev>
References: <97443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97443#issuecomment-689774761
X-GitHub-Login: cschmatzler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue occurs with the stable channel VSCode, unfortunately.

I have also followed the issue you linked, running `nix run -f https://github.com/NixOS/nixpkgs/archive/5717d9d2f7ca0662291910c52f1d7b95b568fec2.tar.gz fontconfig -c fc-cache -f`.
The issue unfortunately still occurs. I have looked into my `/nix/store` directory and found two installations of vscode-1.45.0 with two different hashes - one works, one doesn't.

```
> nix-store -qR $(readlink -f $(which code)) | grep fontconfig
/nix/store/a8s8f3qkcswnfbf4dcfgkq5xzs34lk8v-fontconfig-2.12.6
/nix/store/71v85g151amsy5n8lyd6ifz3vc58cw42-fontconfig-2.12.6-lib

> exa /nix/store | grep vscode
[...]
bwhpiypkbj78fi1p902ppcsbpbd3p7rc-vscode-1.45.0
dlww6piqa4rbl59jj512kvsk2k772q7a-vscode-1.45.0
[...]

> /nix/store/dlww6piqa4rbl59jj512kvsk2k772q7a-vscode-1.45.0/bin/code
/nix/store/dlww6piqa4rbl59jj512kvsk2k772q7a-vscode-1.45.0/bin/.code-wrapped: line 45: 22307 Segmentation fault      (core dumped) ELECTRON_RUN_AS_NODE=1 "$ELECTRON" "$CLI" "$@"

> /nix/store/bwhpiypkbj78fi1p902ppcsbpbd3p7rc-vscode-1.45.0/bin/code
```

The installation with `bwhpiypkbj78fi1p902ppcsbpbd3p7rc` hash works fine and the UI opens.
Pretty new to this entire system so I might be looking in the wrong directions, let me know if you need me to look elsewhere.
