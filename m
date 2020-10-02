From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Fri, 02 Oct 2020 14:04:56 +0000
Message-ID: <96910.c702753498@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#issuecomment-702753498
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'll try and give some useful feedback.
But first, wp4nix works by crawling the WordPress plugin directory API and SVN. It outputs a bunch of JSON files, in total roughly 25MB. These JSON files contain data like plugin/theme/... name, version, svn path and svn revision. They get parsed by the wp4nix `default.nix`, which exposes a bunch of attrsets, so you can use things like `wordpressPackages.plugins.woocommerce`.

The reason why we're using SVN is that with the setup they have there you can republish versions and people do. So the zip you download today does not necessarily have the same hash as the one you download tomorrow.
As a user of it, you'd download all the metadata (so 25MB JSON), but you only build and install the plugins and themes you actually use.

As for this PR:
1) I can't really comment on the Apache2 config changes, because I don't remember when I last configured that software. Although it looks like they're just configuring a virtualhost as opposed to… whatever it's doing now? Just using the default host? What?
2) The update scripts should probably moved up a folder, because you only need one for all themes and one for all plugins, right? You'd need to pass the name, but you can probably just do that with `writeScript` or something like that. That and they're "flawed" for the reasons outlined above, but you might get away with this approach here, since you would always substitute from the binary cache, once it's in there, anways.
3) The database changes seem sensible enough, but they definitely need some kind of migration instructions. I know WordPress doesn't like if you change that kind of thing, so this needs to be tested well.
4) You might run into issues with setting `WP_HOME` and `WP_SITEURL` the way you are doing here, if you ever change them. The reason for this is because WordPress (themes and plugins, idk if core as well) manage to take this and put it into the database. Which is why there are plugins like [this](https://wordpress.org/plugins/wp-migrate-db/).
5) Does the `nixos/tests` test still pass without any changes?

That said, this still looks like an overall improvement :+1:
