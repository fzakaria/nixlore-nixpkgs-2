From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Tue, 18 Jan 2022 21:41:00 +0000
Message-ID: <155517.rc787173099@nixpkgs.nixlore.dev>
In-Reply-To: <155517.rc787133637@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev> <155517.rc787133637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#discussion_r787173099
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

ah, just saw another use. https://github.com/NixOS/nixpkgs/pull/155517/files#diff-0acbea65dd78b9064aee4ece806fe8d84f091d3d69795ccf51fd3981f4e6a612L190

i think turning it into a list would be fine with your suggestion for the assert message, and turning `hostNames` into a nonempty list to remove reliance on the submodule name entirely (since in lists it's going to be pretty not-useful). having this default does sound nice though :confused:
