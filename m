From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.70 -> 0.9.72
Date: Sat, 28 Jan 2023 17:40:18 +0000
Message-ID: <211245.c1407447976@nixpkgs.nixlore.dev>
In-Reply-To: <211245@nixpkgs.nixlore.dev>
References: <211245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211245#issuecomment-1407447976
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, after upgrading to new version (0.9.72) none of my firejailed apps will start anymore.
Three different errors appear, (just four examples, each):

1. mpv | tenacity | mediainfo | zathura | ...
`Cannot start application: Permission denied`
2. chromium | imv | gimp | keepassxc | ...
`Cannot start application: No such file or directory`
3. nano | nvim | fzf | file | ...
`fish: Unknown command: --`
`fish:` 
`--`
`^^`


The last one could be related to:

```
- modif: set --shell=none as the default
- modif: removed --shell= command
```

Source (changelog): https://github.com/netblue30/firejail/releases/tag/0.9.72
Because I use the Fish shell, and there "was" some trouble with this point -> https://github.com/netblue30/firejail/issues/5445

Interesting` is, that all of my wrapped apps:
```
programs.firejail = {
    enable = true;
    wrappedBinaries = { ...
```
won't work since firejail 0.9.72, but if I manually run them like:
`firejail nvim`
most of them work with the current version, too 🤷‍♂️

As workaround I temporary switched back to previous version (over configuration.nix):
```
  nixpkgs.overlays = [
    (self: super: {
      firejail = super.firejail.overrideAttrs (old: {
        version = "0.9.70";
        src = super.fetchFromGitHub {
          owner = "netblue30";
          repo = "firejail";
          rev = "0.9.70";
          sha256  = "sha256-x1txt0uER66bZN6BD6c/31Zu6fPPwC9kl/3bxEE6Ce8=";
        };
      });
    })
  ];
```
which still works fine.

Hope this helps someone somehow...
