From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.4.0 -> 14.4.1
Date: Fri, 29 Oct 2021 11:54:46 +0000
Message-ID: <143399.rc739169212@nixpkgs.nixlore.dev>
In-Reply-To: <143399.rc738526062@nixpkgs.nixlore.dev>
References: <143399@nixpkgs.nixlore.dev> <143399.rc738526062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143399#discussion_r739169212
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -95,7 +95,7 @@ let
>  
>        bundle exec rake gettext:po_to_json RAILS_ENV=production NODE_ENV=production
>        bundle exec rake rake:assets:precompile RAILS_ENV=production NODE_ENV=production
> -      # hack: rake gettext:po_to_json breaks the node_modules folder. We repair it by patching the shebangs again.

I found the culprit and added a patch for it instead. Apparently, the `yarn:install` task was attached to `assets:precompile` in rails. Not sure why it hasn't caused issues previously, though.
