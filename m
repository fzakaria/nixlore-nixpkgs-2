From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfconf: init
Date: Tue, 28 Jun 2022 11:58:50 +0000
Message-ID: <179220.rc908392058@nixpkgs.nixlore.dev>
In-Reply-To: <179220.rc906885080@nixpkgs.nixlore.dev>
References: <179220@nixpkgs.nixlore.dev> <179220.rc906885080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179220#discussion_r908392058
X-GitHub-Login: romildo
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

Being used by many components of Xfce, it is sensible that an override of `xfconf`, if needed, would be better done system wide with overlays, for instance. So I would keep it simple and not add a `package` option.
