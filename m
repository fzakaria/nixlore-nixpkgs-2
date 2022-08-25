From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Thu, 25 Aug 2022 19:33:21 +0000
Message-ID: <188035.rc955349892@nixpkgs.nixlore.dev>
In-Reply-To: <188035.rc953075136@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.rc953075136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r955349892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/generic.nix b/pkgs/development/tools/gomod2nix/generic.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  allowGoReference = true;
> +
> +  subPackages = [ "." ];
> +
> +  nativeBuildInputs = [ makeWrapper installShellFiles ];
> +
> +  passthru = builder;

We should stay with the default passthru usage in case we ever refactor this and it becomes a problem. Changing it right now to the default usage is very easy but not when it is widely used.
