From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Mon, 10 Jan 2022 07:29:58 +0000
Message-ID: <153825.rc780938131@nixpkgs.nixlore.dev>
In-Reply-To: <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780938131
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    systemd.services.teleport = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.teleport}/bin/teleport start" +
> +          optionalString (length cmdlineArgs != 0) (" \\\n  " +
> +            concatMapStringsSep " \\\n  " builtins.toJSON cmdlineArgs);

contrary to what we have implied earlier `toJSON` is *not* sufficient for escaping in systemd directives :frowning_face: see #154113. for time being it may be better to use `script`, `escapeShellArgs`, and exec the main process yourself instead of using `ExecStart`
