From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add TabNine cli and completion-tabnine vim plugin
Date: Thu, 01 Oct 2020 17:08:42 +0000
Message-ID: <99264.r500552240@nixpkgs.nixlore.dev>
In-Reply-To: <99264@nixpkgs.nixlore.dev>
References: <99264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99264#pullrequestreview-500552240
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

missing update commit

When adding new vim plugins, please follow [directions for adding new vim plugins](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs).

The steps should roughly be:
```
git checkout -b <branch-name>
GITHUB_API_TOKEN=[personal token] ./pkgs/misc/vim-plugins/update.py --add "[owner]/[name]"
git push <fork> <branch>
```
you should see the following in your commit history:
```
vimPlugins: update
vimPlugins.[name]: init at <date>
```
If the package needs additional patching or you want to include a meta section, please put the related changes in `pkgs/misc/vim-plugins/overrides.nix`. Do not edit the generated.nix, as those changes will be lost next update.

Why GITHUB_API_TOKEN?
Github limits github queries to 100/hr if you're a guest, but if you have a personal token, it will raise it to 5000/hr. The vim plugin update script will query the repositories to see what the latest release was, which will exceed the unauthenticated query limit.

For documentation on creating a token, please refer [to the official docs](https://docs.github.com/en/free-pro-team@latest/github/authenticating-to-github/creating-a-personal-access-token#creating-a-token)
