From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Fri, 14 Jul 2023 17:39:50 +0000
Message-ID: <240808.rc1263982627@nixpkgs.nixlore.dev>
In-Reply-To: <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1263982627
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, name ? "fetchpijul"
> +, # TODO: Changes in pijul are unordered so there's many ways to end up with the same repository state.
> +  # This makes leaveDotPijul unfeasible to implement until pijul CLI implements
> +  # a way of reordering changes to sort them in a consistent and deterministic manner.
> +  # leaveDotPijul ? false
> +}:
> +if change != null && state != null then
> +  throw "Only one of change or state can be set"

minor nit: I suggest quoting `change` and `state` as it's not immediately clear what is keyword here: `  throw "Only one of 'change' or 'state' can be set"`
