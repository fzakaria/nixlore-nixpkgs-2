From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Tue, 30 Aug 2022 07:52:56 +0000
Message-ID: <185231.rc958128447@nixpkgs.nixlore.dev>
In-Reply-To: <185231.rc958020275@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.rc958020275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r958128447
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -33,15 +33,40 @@ in
> [...]
> +      type = types.bool;
> +      default = cfg.role == "server";
> +      defaultText = literalExpression ''cfg.role == "server"'';
> +      example = false;
> +      description = lib.mdDoc ''
> +        Initialize a cluster if k3s is started for the first time.
> +
> +        If the cluster is already initialized, this option has no effect.

Reading https://rancher.com/docs/k3s/latest/en/installation/datastore/#external-datastore-configuration-parameters I can see that `--datastore-endpoint` shall be kept empty for any embedded DB usage.

It seems like k3s is smart enough to use embedded sqlite by default and to migrate to embedded etcd automatically when the server gets `--cluster-init` or when another server joins the 1st one.

So I'll just keep this option `false` by default and improve the docs to let users understand that this flag enables embedded etcd mode.
