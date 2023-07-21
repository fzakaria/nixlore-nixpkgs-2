From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 17:58:58 +0000
Message-ID: <237838.rc1270942603@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270942603
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -437,6 +556,13 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
> +    assertions = [{
> +      assertion = null != cfg.upgradeFrom
> +        -> cfg.upgradeFrom.settings.new-bindir == "${cfg.package}/bin"
> +        -> cfg.upgradeFrom.settings.old-bindir == "${cfg.upgradeFrom.package}/bin"
> +        -> lib.versionOlder cfg.upgradeFrom.package.version cfg.package.version;
> +      message = "Refusing to downgrade postgresql data from ${cfg.package.version} to ${cfg.upgradeFrom.package.version}";

I'd prefer to place these three conditions into three distinct assertions (and dedicated messages for each case). When seeing this message, you'd have to guess what's wrong and check the source-code.
