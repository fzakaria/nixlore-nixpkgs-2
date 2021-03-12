From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Fri, 12 Mar 2021 20:41:11 +0000
Message-ID: <116074.rc593437710@nixpkgs.nixlore.dev>
In-Reply-To: <116074.patch.3c7df2a3cb45@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.patch.3c7df2a3cb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r593437710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +      # Create a temporary home dir to stop bundler from complaining
> +      mkdir $NIX_BUILD_TOP/tmp_home
> +      export HOME=$NIX_BUILD_TOP/tmp_home
> +
> +      export RAILS_ENV=production
> +
> +      bundle exec rake db:migrate >/dev/null
> +      rm -rf tmp/*

```suggestion
      rm -r tmp/*
```
