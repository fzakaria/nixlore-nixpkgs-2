From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana: provision data in YAML
Date: Sat, 17 Sep 2022 10:03:15 +0000
Message-ID: <191464.c1250041974@nixpkgs.nixlore.dev>
In-Reply-To: <191464@nixpkgs.nixlore.dev>
References: <191464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191464#issuecomment-1250041974
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not directly addressed by https://github.com/NixOS/nixpkgs/issues/144575, since Grafana module doesn't have an extraConfig

I disagree here: yes, one of the original motivations for RFC42 was to get rid of extraConfig, but IMHO this is a sufficient, but not necessary property to be a case of RFC42. In the end it's a (pretty reasonable) style of writing modules.

In fact, you're listing a few issues that RFC42 also addresses, such as having to track upstream options.

Now to the motivation of the issue itself: first of all a disclaimer, I don't know from memory how to configure Grafana without the NixOS module, so some minor details might not be completely correct, but:

* we could implement a `services.grafana.settings` for everything that belongs in e.g. `grafana.ini`
* we could add `services.grafana.provisioning.settings` that the structure of provisioning settings for dashboards/datasoruces.
* for both trees we should use a `freeformType` to make sure that we don't have to track every single config option. However I think we should keep the existing options since we already have docs adn proper type checking for that (and it would be a waste to throw that away)
* as you already mentioned, we could also add `services.grafana.provisioning.path` which points to a directory containing yaml files.
* I guess we could even allow both `path` and `settings` and create a store-path that contains a JSON-file with the Nix attr-set from `services.grafana.provisioning.settings` and YAML files from `services.grafana.provisioning.path`.
* If any of these options in `services.grafana.provisioning` is set, `services.grafana.settings.paths.provisioning` should be automatically set (which is already the case, but with an environment variable `GF_PATHS_PROVISIONING`).

Additionally there are a few things to look out for:
* I really dislike it when we break APIs just because we can and not because of an actual need (such as breaking changes). I operate a big fleet of NixOS machines for a living and there are a lot of challenges when updating NixOS for us, so these kinds of API changes are just an (IMHO unnecessary burden). This means that we should aggressively use `mkRenamedOptionModule` to make sure that all top-level settings are properly mapped to `settings` (i.e. `services.grafana.port` is mapped to `services.grafana.settings.server.http_port`). I'm fine with removing this layer after a few NixOS releases, but I think throwing the entire API away just now is way too harsh.
* The same thing applies to `services.grafana.provision.{datasources,dashbaords,notifiers}`, of course.
* We have to check for potential conflicts between `extraOptions` (i.e. custom settings that are passed as environment vars) and our new settings facility. This means that `extraOptions` should take precedence over settings (or a big warning is shown in the release notes and on evaluation that `extraOptions` are potentially overridden now).

This is just a braindump of my current thoughts, not a completely thought-out suggestion. Does this make sense to you?
