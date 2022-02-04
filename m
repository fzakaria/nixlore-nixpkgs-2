From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Fri, 04 Feb 2022 00:11:35 +0000
Message-ID: <139075.c1029519311@nixpkgs.nixlore.dev>
In-Reply-To: <139075@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#issuecomment-1029519311
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot seem to reproduce this with the example configuration given in a vm.
```sh
> fgrep experimental-features /etc/nix/nix.conf
experimental-features = nix-command flakes
```

Could something else be writing to `nix.extraOptions` or `nix.settings`? You could test it by writing some debugging assertion or use `mkRemovedOptionModule` to get a trace of where it is called, but I am afraid such assertions wouldn't be able to distinguish merging of `nix.extraOptions`.
