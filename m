From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Wed, 21 Apr 2021 23:06:28 +0000
Message-ID: <119966.rc617949913@nixpkgs.nixlore.dev>
In-Reply-To: <119966.rc617631608@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.rc617631608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r617949913
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -0,0 +1,17 @@
> +{ system ? builtins.currentSystem }:
> +let
> +  # nixpkgs / devshell is only used for development. Don't add it to the flake.lock.
> +  devshellGitRev = "709fe4d04a9101c9d224ad83f73416dce71baf21";
> +
> +  nixpkgsSrc = ./.;
> +
> +  devshellSrc = fetchTarball {

Thanks for pointing this out! We had a large discussion over at [`divnix/devos`](https://github.com/divnix/devos) if this is an antipattern or actually a good pattern. Most lock files, support some notion of development dependencies and "usage" dependency (for not to say "runtime").

For example [`flake-utils-plus`](https://github.com/gytis-ivaskevicius/flake-utils-plus) like `numtide/flake-utils` has a policy to depend on nothing, but `builtins`. This makes a lot of sense so that no subtle incompatibilities would be introduced since coded against one nixpkgs version it could be instantiated with another.

Importing those dependencies via flake inputs, for those packages it would be absolutely out of question to provide such development amentities. Until flakes support dev-only (optional) dependencies, which are not required for using a flake, this is the only pattern we could find to map this use case concisely into code.

Would you be ok to remain explicit in a sense that once flake supports that, we can change it, or would you still prefer to bury that subtle distinction and make it explicit once flake's support it? I don't have any vested preferences here.
