From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-syntax-highlighting: Add regexp to list of highlighters
Date: Thu, 01 Dec 2022 19:09:09 +0000
Message-ID: <197375.c1334225034@nixpkgs.nixlore.dev>
In-Reply-To: <197375@nixpkgs.nixlore.dev>
References: <197375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197375#issuecomment-1334225034
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @voidzero could you walk me through how can I test it? For now, it can be only merged into unstable except if you have a good reason for why we would need to backport it to 22.11 ?

Yes @RaitoBezarius thanks. Please follow these steps:

```nix
programs.zsh = {
  ohMyZsh = {
    enable = true;
    customPkgs = with pkgs; [
      zsh-fast-syntax-highlighting
    ];
    syntaxHighlighting = {
      enable = true;
    };
  };
};
```

then, open a zsh shell and issue this to enable the highlighting:
```
ZSH_HIGHLIGHT_HIGHLIGHTERS+=(regexp)
ZSH_HIGHLIGHT_REGEXP+=('([0-9]{1,3}\.){3}[0-9]{1,3}$' fg=yellow,bold)
ping 127.0.0.1
```
The 127.0.0.1 in the ping command should become bold yellow.

The request for a backport is because this feature already exists in the installed package. It is only not supported by the nix derivation, which seems to me to be more like a deficiency than a new feature request or version bump request. Thank you.
