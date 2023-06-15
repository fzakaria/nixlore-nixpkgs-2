From: "Animeshz" <Animeshz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ruby-modules: proper treatment to ruby modules of type git/url
Date: Thu, 15 Jun 2023 12:05:27 +0000
Message-ID: <237917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237917
X-GitHub-Login: Animeshz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes https://github.com/NixOS/nixpkgs/issues/128223

`rubyPackages.bundlerApp` was failing for builds coming from :git or a :url.

###### This fixes it in regards to

* Mark suffix be 12 character ref instead of version as specified by [rubygems/bundler/.../git.rb#L103](https://github.com/rubygems/rubygems/blob/7a7b234721c375874b7e22b1c5b14925b943f04e/bundler/lib/bundler/source/git.rb#L103) bundler for `:git`.
* Add prefix `bundler/` when copying man pages when using either of `:git` or `:url` because -
  * nix delegates to bundler specified by [nixpkgs/.../gem/default.nix#L184-L200](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem/default.nix#L184-L200)
  * which adds a `bundler/` prefix specified by [rubygems/bundler/.../bundler.rb#L285-L291](https://github.com/rubygems/rubygems/blob/7a7b234721c375874b7e22b1c5b14925b943f04e/bundler/lib/bundler.rb#L285-L291)).

If there's any problem in formatting or code style please let me know! Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237917
base-commit: 905c6263e0c3e88100f3f8c772f93da9dd2b3dfd
