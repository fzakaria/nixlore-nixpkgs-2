From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Mon, 09 Jan 2023 06:19:57 +0000
Message-ID: <209725.rc1064310131@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064184925@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064184925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064310131
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> [...]
> +{
> +  options.services.cookbook = {
> +    enable = mkEnableOption (mdDoc "cookbook service");
> +    vhost = mkOption {
> +      type = types.str;
> +      description = mdDoc "Domain to serve on";
> +    };
> +    package = mkOption {

`mkPackageOptionMD` to be precise, `mkPackageOption` produce docbook and causes the nixpkgs doc workflow to fail.
