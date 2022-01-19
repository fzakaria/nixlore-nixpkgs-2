From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Wed, 19 Jan 2022 12:57:07 +0000
Message-ID: <155517.rc787718140@nixpkgs.nixlore.dev>
In-Reply-To: <155517.rc787133637@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev> <155517.rc787133637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#discussion_r787718140
X-GitHub-Login: Radvendii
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

when I say mark `hostNames` as deprecated I mean it's still there and can be set, but produces a warning saying it's deprecated, and there will be a `mkDefault` setting `hostNames` to `[ name ] ++ extraHostNames` (just like right now it's `mkDefault`ed to `[ name ]`)
