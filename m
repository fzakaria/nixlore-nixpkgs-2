From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Tue, 18 Jan 2022 20:41:58 +0000
Message-ID: <155517.rc787133637@nixpkgs.nixlore.dev>
In-Reply-To: <155517.patch.552b80dc51d4@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev> <155517.patch.552b80dc51d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#discussion_r787133637
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -269,10 +267,10 @@ in
>        [ { assertion = cfg.forwardX11 -> cfg.setXAuthLocation;
>            message = "cannot enable X11 forwarding without setting XAuth location";
>          }
> -      ] ++ flip mapAttrsToList cfg.knownHosts (name: data: {
> -        assertion = (data.publicKey == null && data.publicKeyFile != null) ||
> -                    (data.publicKey != null && data.publicKeyFile == null);
> -        message = "knownHost ${name} must contain either a publicKey or publicKeyFile";

this use sounds like a pretty good reason to have knownHosts be an attrset right now, though that point also becomes moot if you can add the assert into the knownHosts submodule type
