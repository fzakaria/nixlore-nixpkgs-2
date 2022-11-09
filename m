From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Wed, 09 Nov 2022 08:24:52 +0000
Message-ID: <199150.r1173539532@nixpkgs.nixlore.dev>
In-Reply-To: <199150@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#pullrequestreview-1173539532
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about it, and while it is kinda out of scope of this PR, but don't you think `*.path` options are completely useless? No one is gonna build one huge YAML for everything. People usually have a folder of alerting YAMLs.
Do you think we can remove `alerting.*.path` setttings, add `alerting.path` setting that would point to a directory and symlink it to `$out/provisioning/alerting` like [upstream does](https://grafana.com/docs/grafana/latest/administration/provisioning/#alerting)? Then we would also be able to convert `alerting.*.settings` to `alerting.*`, which should be a nicer syntax.
