From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum, nixos/flarum: init at 0.1.0-beta.13
Date: Thu, 18 Mar 2021 00:30:15 +0000
Message-ID: <96869.c801528365@nixpkgs.nixlore.dev>
In-Reply-To: <96869@nixpkgs.nixlore.dev>
References: <96869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96869#issuecomment-801528365
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@astro - see https://github.com/aanderse/nixpkgs/blob/48c8f0302af71c4db7f271bfe51bb157ed4b2831/nixos/modules/services/web-apps/flarum.nix for my take on the module.

A few notes:
- unfortunately a few immutable files need to remain in mutable paths1, via symlink: `${cfg.stateDir}/public/index.php`, `${cfg.stateDir}/public/.htaccess` (though not really, this is a `httpd` specific file), `${cfg.stateDir}/flarum`, and `${cfg.stateDir}/site.php`
- i removed "misleading" options - options which have no impact after the initial install of the application - replacing them with a single `installConfig` option (which could use a more descriptive name possibly) because if a sysadmin ever changed the value of `database`, `forumTitle`, or `baseUrl` they might get confused why there was no change (and in the case of `database` why their web application suddenly doesn't work)
- i used `systemd.tmpfiles.rules` to provision directories and symlink required files into place which has a few benefits over the way it was
- i don't do `nginx` and the config you had didn't immediately work with the changes i had so i switched to `httpd` to make it easier on me (you should switch back to `nginx` asap)
- i added a `flarum` command to the `systemPackages` which wraps the `flarum` commend so a sysadmin can type `flarum migrate` or `flarum cache:clear` after packages updates
- maybe some more...?

There is definitely some room for improvement:
- maybe we want to consider running migrations automatically, maybe we don't... if we do then a separate `flarum-update.service` would be a good idea
- it would be nice if we could add more options to `database` **that actually did something if the sysadmin ever changed them** - i have some ideas on how to achieve this, but maybe that is for a future PR
- the `installConfig` option should probably be renamed and it requires a better `description`
  - it is "nice" in that it the default value will get you an instance of `flarum` up and running quickly, but it also hardcodes the default admin password to a known value in the nix store so a big warning of "change the password immediately" is important (maybe even important enough to add to the `.enable` description... "Whether to enable the Flarum discussion platform and configure a default admin account with username 'admin' and password 'blah' which you should immediately change", etc...)

Questions? Comments? Love it? Hate it? Let me know. I hope this has helped.

1. well not really "need to"... but it wouldn't be worth the hassle, they're small files anyways :man_shrugging:
