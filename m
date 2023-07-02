From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbt-core: init at 1.4.4
Date: Sun, 02 Jul 2023 04:40:14 +0000
Message-ID: <220305.rc1249202438@nixpkgs.nixlore.dev>
In-Reply-To: <220305.patch.75d6051294ec@nixpkgs.nixlore.dev>
References: <220305@nixpkgs.nixlore.dev> <220305.patch.75d6051294ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220305#discussion_r1249202438
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dbt/default.nix b/pkgs/development/tools/dbt/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +    src = python3Packages.fetchPypi {
> +      inherit pname version;
> +      sha256 = "sha256-ebPQTfhNWp0JwuZp7FvMULFxPsefRoPP3qhVg7QeRvA=";
> +    };
> +
> +    propagatedBuildInputs = with python3Packages; [
> +      jsonschema_3

I removed `jsonschema_3` in https://github.com/NixOS/nixpkgs/pull/240465, but fortunately `hologram` removed its upper bound on its jsonschema dependency in 0.0.16.
