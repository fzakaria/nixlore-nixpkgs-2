From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Mon, 26 Sep 2022 16:11:30 +0000
Message-ID: <191768.c1258283245@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1258283245
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything major except for Grafana refactoring is done. Some minor things are (not all of which I have it in me to do):
- [x] Add descriptions to new `alerting.*` options simialar to new descriptions for `dashboards` options
- [x] The warning about storing passwords in Nix store doesn't work with new config style, fix it
- [x] Maybe tests can be refactored to implement more DRY
- [x] Probably can add a bit more NixOS options for `alerting.*` stuff
- [ ] Find a nicer way to assert for `alerting.*` stuff, if possible. We currently declare `settings` as `nullOr submodule` and make default value a `null`. An empty submodule isn't actually a `{}`, so we can't check `settings` against a `{}`, and Nix doesn't currently have an "empty submodule" struct. This is described in detail here: #112494
- [x] Increase stylistic consistency (how array of attrs are written, convert everything into YAML instead of JSON, etc.)
- [x] Fix markdown docs
