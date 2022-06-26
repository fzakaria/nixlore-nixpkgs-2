From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfconf: init
Date: Sun, 26 Jun 2022 23:22:27 +0000
Message-ID: <179220.rc906885080@nixpkgs.nixlore.dev>
In-Reply-To: <179220.patch.d18aeb635148@nixpkgs.nixlore.dev>
References: <179220@nixpkgs.nixlore.dev> <179220.patch.d18aeb635148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179220#discussion_r906885080
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xfconf.nix b/nixos/modules/programs/xfconf.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +in {
> +  meta = {
> +    maintainers = teams.xfce.members;
> +  };
> +
> +  options = {
> +    programs.xfconf = {

I think it's better if you add a `package` option that defaults to `pkgs.xfce.xfconf`, then pass that result to systemPackages and dbus packages.
