From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kore:_3.3.1_=E2=86=92_4.0.1?=
Date: Mon, 07 Dec 2020 10:44:40 +0000
Message-ID: <106158.rc537405301@nixpkgs.nixlore.dev>
In-Reply-To: <106158.rc537389777@nixpkgs.nixlore.dev>
References: <106158@nixpkgs.nixlore.dev> <106158.rc537389777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106158#discussion_r537405301
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/kore/default.nix b/pkgs/development/web/kore/default.nix
> @@ -1,19 +1,30 @@
> [...]
> -  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "ACME=1"
> +    "TASKS=1"
> +    "PGSQL=1"
> +    "JSONRPC=1"
> +    "DEBUG=1"

`DEBUG` only enables an option, allowing to run applications in debug mode which is desireable for people developing `kore` applications on NixOS.

> `DEBUG=1` (enables use of -d for debug)

However, it could be an idea to make the build flags configurable using the derivation's arguments.
