From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 08 Jun 2022 18:29:11 +0000
Message-ID: <162484.rc892727809@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc884257818@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc884257818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r892727809
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/bundle.nix b/nixos/modules/services/web-servers/keter/bundle.nix
> @@ -0,0 +1,41 @@
> [...]
> +, stdenv
> +, ...
> +}:
> +
> +let
> +  str.stanzas = [{
> +    # we just use nix as an absolute path so we're not bundling any binaries
> +    type = "webapp";

Can you change the `mkEnableOption` then? [^1]
```nix
    enable = lib.mkEnableOption "keter, a web app deployment manager. Note this module only supports application hotswap or whatever this is called you change this";
 ```
[^1]: Also, having two instances of your app, load balancing between them and A-B updates seems like a saner solution but that's beside the point.
