From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Mon, 08 Aug 2022 08:50:34 +0000
Message-ID: <185039.rc939989057@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc939672218@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc939672218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r939989057
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +    environment.systemPackages = [
> +      patroni
> +      postgresql
> +      (mkIf cfg.raft pkgs.python310Packages.pysyncobj)
> +    ];
> +
> +    environment.sessionVariables = {
> +      PATRONICTL_CONFIG_FILE = "${configFile}";

I didn't think about that. It could definitely lead to some confusion.
Pointing to a symlink in /etc would solve that.
