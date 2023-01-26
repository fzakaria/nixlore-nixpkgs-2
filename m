From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 16:37:26 +0000
Message-ID: <212684.rc1088085283@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1088082552@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1088082552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088085283
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/optionsToDocbook.py b/nixos/lib/make-options-doc/optionsToDocbook.py
> @@ -187,21 +186,31 @@ def myst_role(self, token, tokens, i, options, env):
> [...]
> -    # TODO maybe fork the plugin and have only a single rule for all?
> -    .use(container_plugin, name="{.note}")
> -    .use(container_plugin, name="{.important}")
> -    .use(container_plugin, name="{.warning}")
> -    .use(deflist_plugin)
> -    .use(myst_role_plugin)
> -)
> +class Converter:

this class won't live to see the end of this PR. it'll be turned into a base class for derivers with more descriptive names, like `options.DocBookConverter`. is that good?
