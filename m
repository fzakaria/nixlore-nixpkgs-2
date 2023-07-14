From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rwedid: init at 0.3.2
Date: Fri, 14 Jul 2023 19:44:29 +0000
Message-ID: <237942.rc1264091801@nixpkgs.nixlore.dev>
In-Reply-To: <237942@nixpkgs.nixlore.dev>
References: <237942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237942#discussion_r1264091801
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/rwedid.nix b/nixos/modules/hardware/rwedid.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cfg = config.programs.rwedid;
> +in {
> +  meta.maintainers = with lib.maintainers; [ janik ];
> +
> +  options = {
> +    programs.rwedid = {
> +      enable = lib.mkEnableOption (lib.mdDoc "Read and write EDID data over an I2C bus");
> +      package = lib.mkPackageOptionMD pkgs "rwedid" { };

We don't usually include a `.package` option in NixOS modules, unless there are multiple options available.
