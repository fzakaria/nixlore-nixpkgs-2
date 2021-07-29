From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Thu, 29 Jul 2021 11:51:16 +0000
Message-ID: <130835.rc679079690@nixpkgs.nixlore.dev>
In-Reply-To: <130835.rc673877969@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.rc673877969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r679079690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffsitter/default.nix b/pkgs/tools/text/diffsitter/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.6.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "afnanenayet";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-I4DruNglY8iok+UN/nvlKoqQJgL+F9O+9S0+64lk7OE=";
> +    fetchSubmodules = true;

> symlinking just the source seems like a very minor benefit

No, it is not. We don't have the source twice in the cache and also only need to update the package once.

> people overriding would expect to override the source of just that package and probably wouldn't end up changing this package anyways.

You can't really override a package without looking at the package definition first. If someone is doing that than really anything can happen because not every package is the same and just overwriting src or patches is often enough but not always.

> built result

I am not talking about the build results. I am talking about the vendored source files.
