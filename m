From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faq: init at unstable-2022-01-09
Date: Tue, 04 Jul 2023 06:52:27 +0000
Message-ID: <170286.rc1251573943@nixpkgs.nixlore.dev>
In-Reply-To: <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
References: <170286@nixpkgs.nixlore.dev> <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170286#discussion_r1251573943
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faq/default.nix b/pkgs/development/tools/faq/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "faq";
> +  version = "0.0.7";
> +
> +  buildInputs = with pkgs; [
> +    git
> +    jq

Technically, if you only copy `${jq.dev}/include/*.h` into a certain directory during `buildPhase`, you don't need it here, and you can leave `buildPhase` as is.
