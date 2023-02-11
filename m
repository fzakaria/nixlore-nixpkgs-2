From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gimme-aws-creds: init at 2.5.0
Date: Sat, 11 Feb 2023 12:34:31 +0000
Message-ID: <206598.rc1103619729@nixpkgs.nixlore.dev>
In-Reply-To: <206598.rc1102010622@nixpkgs.nixlore.dev>
References: <206598@nixpkgs.nixlore.dev> <206598.rc1102010622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206598#discussion_r1103619729
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +        src = self.fetchPypi {
> +          inherit (oldAttrs) pname;
> +          inherit version;
> +          hash = "sha256-tF6JphCc/Lfxu1E3dqotZAjpXEgi+DolORi5RAg0Zuw=";
> +        };
> +      });
> +
> +      okta = super.okta.overridePythonAttrs (oldAttrs: rec {

`gimme-aws-creds` uses a really outdated version of okta lib.
I wanted to create the derivation for okta at the current version and adapt it for `gimme-aws-creds`
I don't think a lot of project will use such an old okta version.
