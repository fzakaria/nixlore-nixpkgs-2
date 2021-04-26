From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network: allow configuring tempaddr for undeclared interfaces
Date: Mon, 26 Apr 2021 07:23:51 +0000
Message-ID: <118037.rc620034820@nixpkgs.nixlore.dev>
In-Reply-To: <118037.rc611905629@nixpkgs.nixlore.dev>
References: <118037@nixpkgs.nixlore.dev> <118037.rc611905629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118037#discussion_r620034820
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1039,6 +1047,20 @@ in
> [...]
> +    networking.ipv6PrivacyExtensions = mkOption {
> +      default = if cfg.enableIPv6 then "default" else "disabled";
> +      type = types.enum (lib.attrNames tempaddrValues);
> +      description = ''
> +        Whether to enable IPv6 Privacy Extensions for interfaces not
> +        specified explicitly in <option>networking.interfaces</option>.
> +
> +        This sets the ipv6.conf.*.use_tempaddr sysctl for all

I thought the reference to `networking.interfaces` would be enough. I have added a reference in the other direction though, since I think the global option is likely to be more useful in typical scenarios.
