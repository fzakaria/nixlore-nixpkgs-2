From: "croissong" <croissong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeswitch: 0.7.2 -> 0.8.0
Date: Sun, 06 Aug 2023 17:35:39 +0000
Message-ID: <247462.c1666929744@nixpkgs.nixlore.dev>
In-Reply-To: <247462@nixpkgs.nixlore.dev>
References: <247462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247462#issuecomment-1666929744
X-GitHub-Login: croissong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @bryanasdev000
do you think it could make sense to include the shell file generation in the package?
I have the following setup for zsh (as an overlay for v0.8.0):
```nix
nativeBuildInputs = prev.nativeBuildInputs ++ [super.installShellFiles];
postInstall = ''
  mv $out/bin/main $out/bin/switcher
  mkdir $out/share
  $out/bin/switcher init zsh > $out/share/switch.zsh
  installShellCompletion --cmd switch --zsh <($out/bin/switcher completion --cmd switch zsh)
'';
```
this 1) sets up the shell completion and 2) allows sourcing `share/switch.zsh` more easily in a plugin manager.
I suppose the same could be included for bash & fish, but I'm not sure this would be considered idiomatic.
