From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jf: 0.2.2 -> 0.3.3
Date: Thu, 25 May 2023 14:57:52 +0000
Message-ID: <234005.rc1205646968@nixpkgs.nixlore.dev>
In-Reply-To: <234005.rc1205645739@nixpkgs.nixlore.dev>
References: <234005@nixpkgs.nixlore.dev> <234005.rc1205645739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234005#discussion_r1205646968
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jf/default.nix b/pkgs/development/tools/jf/default.nix
> @@ -1,17 +1,28 @@
> [...]
> -  cargoHash = "sha256-W8/6EiqevF7mX2cgdv9/USVnSVxQ/J6I3Cq/UJyZOxU=";
> +  cargoHash = "sha256-H9UZCKy+0xL6J8f/6yCiM4X5TMOrN8UEEDwxqNR7xQY=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  # skip auto manpage update
> +  checkFlags = [
> +    "--skip tests::update_manpage"

alternatively you can use `buildNoDefaultFeatures = true;`, which should disable the manpage feature and skip this test
