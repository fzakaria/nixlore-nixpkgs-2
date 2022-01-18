From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Assert that users keys are all one-line
Date: Tue, 18 Jan 2022 19:56:38 +0000
Message-ID: <155427.rc787104057@nixpkgs.nixlore.dev>
In-Reply-To: <155427.rc786577281@nixpkgs.nixlore.dev>
References: <155427@nixpkgs.nixlore.dev> <155427.rc786577281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155427#discussion_r787104057
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -65,10 +65,13 @@ let
> [...]
>        mode = "0444";
> -      source = pkgs.writeText "${u.name}-authorized_keys" ''
> -        ${concatStringsSep "\n" u.openssh.authorizedKeys.keys}
> -        ${concatMapStrings (f: readFile f + "\n") u.openssh.authorizedKeys.keyFiles}
> -      '';
> +      source =
> +        let inherit (u.openssh.authorizedKeys) keys keyFiles; in
> +        assert !(lib.any (lib.hasInfix "\n") keys);

Excellent idea! Let me experiment with it
