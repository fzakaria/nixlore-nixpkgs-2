From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.4.0 -> 14.4.1
Date: Thu, 28 Oct 2021 15:58:21 +0000
Message-ID: <143399.rc738536744@nixpkgs.nixlore.dev>
In-Reply-To: <143399.rc738526062@nixpkgs.nixlore.dev>
References: <143399@nixpkgs.nixlore.dev> <143399.rc738526062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143399#discussion_r738536744
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -95,7 +95,7 @@ let
>  
>        bundle exec rake gettext:po_to_json RAILS_ENV=production NODE_ENV=production
>        bundle exec rake rake:assets:precompile RAILS_ENV=production NODE_ENV=production
> -      # hack: rake gettext:po_to_json breaks the node_modules folder. We repair it by patching the shebangs again.

The `buildPhase` we use looks like this: 
```
      runHook preBuild

      export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
      bundle exec rake gettext:po_to_json RAILS_ENV=production NODE_ENV=production
      bundle exec rake rake:assets:precompile RAILS_ENV=production NODE_ENV=production
      bundle exec rake gitlab:assets:compile_webpack_if_needed RAILS_ENV=production NODE_ENV=production
      bundle exec rake gitlab:assets:fix_urls RAILS_ENV=production NODE_ENV=production
      bundle exec rake gitlab:assets:check_page_bundle_mixins_css_for_sideeffects RAILS_ENV=production NODE_ENV=production

      runHook postBuild
```

Maybe also works for you and fixes the bugs you were/are observing?

Edit: We also apparently take webpack from `nodePackages`? Seems like our gitlab derivation and module have drifted away from nixpkgs over time.
