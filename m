From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sun, 02 Jan 2022 17:56:25 +0000
Message-ID: <149532.rc777237999@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.fc614c37c653@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.fc614c37c653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r777237999
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/meta-attributes.section.md b/nixos/doc/manual/development/meta-attributes.section.md
> @@ -38,3 +39,12 @@ file.
> [...]
> +-  `buildDocsInSandbox` determines whether the option documentation
> +   for the module can be built in a derivation sandbox, and thus cached
> +   between builds. The default is `true` and should usually not be
> +   changed; set it to `false` only if the module requires access to `pkgs`
> +   in its documentation (e.g. because it loads information from a linked
> +   package to build an option type) or if its documentation depends on
> +   other modules that also aren't sandboxed (e.g. by using types defined
> +   in the other module).

Please explain why the sandbox is used and why it imposes restrictions on option attributes.
