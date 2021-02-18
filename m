From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/gitlab: Clean config dir, switch to puma, split PreStart script and more
Date: Thu, 18 Feb 2021 19:11:08 +0000
Message-ID: <113635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113635
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Various improvements to the GitLab service:

#### Clean up the config dir more thoroughly

Remove all the subdirectories in `config` on start.

From one version of GitLab to the next, the files in the `config` directory changes. Since we're only overwriting the existing files
with ones from the repo, cruft sometimes gets left behind, occationally causing issues.

Ideally, all configuration put in the `config` directory is declared by NixOS options and we could just remove the whole directory on start, but I'm not sure if that's the case. It would also require a little bit of additional rework and testing. The subdirectories,
however, should seldom contain user configuration and the ones that frequently does, `initializers`, is already removed on start.

#### Switch from unicorn to puma

Puma is the new upstream default server since GitLab 13.

#### Make gitlab.service's `PreStart` into two new services

Make the config initialization script run in gitlab.service's `PreStart` section into two new services, `gitlab-config.service` and
`gitlab-db-config.service`. Other services can then depend on the config scripts they need instead of unnecessarily depending on
`gitlab.service`. This makes the reason for the configured service dependencies much clearer and should also reduce the restart time of the `gitlab` service quite a lot, when triggered manually.

Also, set up stricter service dependencies, using `bindsTo`, to ensure that if a service fails or is stopped, its dependants are also
stopped. For example, if we're using the `postgresql` service and it's stopped, `gitlab.service` and `gitlab-sidekiq.service`, which depend on it to function, should also be stopped.

#### Change default SMTP port, enable postfix only if used

Change the default SMTP port to `25`, to better match the default address `localhost`. This gets rid of some error outputs in the test, where it fails to connect to localhost:465.

Also, don't enable postfix by default unless it's actually useful to us.

#### Test pages and mailroom service start

Make sure that the `gitlab-pages` and `gitlab-mailroom` services at least start.

#### Make PSQL a function rather than a variable in gitlab-postgresql

cc @jslight90

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113635
base-commit: 24e89ccb7576b945df72681075ef2428b4ea391c
