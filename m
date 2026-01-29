From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Thu, 29 Jan 2026 07:33:17 +0000
Message-ID: <225601.rc2740325955@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc2729620691@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc2729620691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2740325955
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -395,32 +390,24 @@ in
> [...]
>        systemd.services.i2pd = {
>          description = "Minimal I2P router";
>          after = [ "network.target" ];
>          wantedBy = [ "multi-user.target" ];
>          serviceConfig = {
> -          User = "i2pd";
> -          WorkingDirectory = cfg.config.datadir;
> +          User = "i2pd-dyn";

> Hmm, if, for some reason, there's a user with the name "i2pd", DynamicUser would reuse it instead of creating a temporary one (iirc). But, since we'v removed user definition, maybe that would actually be an expected behavior... I think I'll remove User definition entirely.
> 
> From the systemd.exec(5)
> 
> > DynamicUser=
> > Takes a boolean parameter. If set, a UNIX user and group pair is allocated dynamically when the unit is started, and released as soon as it is stopped. [...] The user and group name to use may be configured via User= and Group= (see above). If these options are not used and dynamic user/group allocation is enabled for a unit, the name of the dynamic user/group is implicitly derived from the unit name. [...]. **If a statically allocated user or group of the configured name already exists, it is used and no dynamic user/group is allocated**. Note that if User= is specified and the static group with the name exists, then it is required that the static user with the name already exists. Similarly, if Group= is specified and the static user with the name exists, then it is required that the static group with the name already exists.

So do I understand correctly that you decided to also rely upon the unit name to define the user & group name? I think that maybe it'd be nice to explicitly define this.
