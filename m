From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Assert that users keys are all one-line
Date: Tue, 18 Jan 2022 09:47:39 +0000
Message-ID: <155427.rc786577281@nixpkgs.nixlore.dev>
In-Reply-To: <155427.patch.7d379773d279@nixpkgs.nixlore.dev>
References: <155427@nixpkgs.nixlore.dev> <155427.patch.7d379773d279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155427#discussion_r786577281
X-GitHub-Login: pennae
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

this is better done with a different type on the `openssh.authorizedKeys` option, or if that's not feasible with a module-level assertion that also prints *which* key is invalid. while an assert does protect you from malformed keys it'll also remove all information about which key was faulty and where it was defined. (types preserve both, assertions can preserve the former easily.)
