From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Wed, 02 Nov 2022 12:05:49 +0000
Message-ID: <199150.rc1011651139@nixpkgs.nixlore.dev>
In-Reply-To: <199150.patch.4a73fad51552@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.patch.4a73fad51552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1011651139
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -974,22 +974,129 @@
> [...]
> +                  <xref linkend="opt-services.grafana.provision.dashboards.settings.apiVersion" />).
> +                </para>
> +              </listitem>
> +              <listitem>
> +                <para>
> +                  Instead of declaring datasources and dashboards in
> +                  pure Nix, it’s also possible to specify configuration
> +                  directories with YAML instead using

Actually, you don't *have to* specify directories. I'm not sure if you even **can** specify directories in this case, since directories will be named `datasources.yaml` and I'm not sure if Grafana checks if `*.yaml` is actually a file or not.
It is probably a good idea to test what behaviours we support and what behaviours we don't support, and change either this changelog entry or the description of `path` options accordingly.
