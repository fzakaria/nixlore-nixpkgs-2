From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Mon, 08 Aug 2022 07:54:31 +0000
Message-ID: <185039.rc939936407@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc939671836@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc939671836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r939936407
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +      patroni = {
> +        description = "Runners to orchestrate a high-availability PostgreSQL";
> +
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" ];
> +
> +        script = ''
> +          ${concatStringsSep "\n" (attrValues (mapAttrs (name: path: "export ${name}=\"$(<'${path}')\"") cfg.environmentFiles))}

I think `LoadCredentials` is designed for services that can read secrets from a file directly. I found a [relevant discussion](https://github.com/systemd/systemd/issues/19604#issuecomment-843280202) about it.
Patroni can read them only from either the 1 config file or env variables, so with `LoadCredentials` I would still need the same exports, but with an extra hoop.
I don't find this satisfying either, but that's the best solution I have found so far.
