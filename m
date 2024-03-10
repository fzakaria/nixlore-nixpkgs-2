From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Sun, 10 Mar 2024 17:01:44 +0000
Message-ID: <133542.c1987295117@nixpkgs.nixlore.dev>
In-Reply-To: <133542@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#issuecomment-1987295117
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval:

```

       error: undefined variable 'pinentryFlavor'

       at /nix/store/ngy0l9sly1qqg049584bwbiz9bb5x1mv-nixpkgs-src/nixos/modules/services/security/yubikey-agent.nix:40:49:

           39|     # yubikey-agent package
           40|     systemd.user.services.yubikey-agent = mkIf (pinentryFlavor != null) {
             |                                                 ^
           41|       path = [ config.programs.gnupg.agent.pinentryPackage ];
❯ 
```
