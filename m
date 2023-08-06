From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atsi: init at 0.0.11
Date: Sun, 06 Aug 2023 11:59:13 +0000
Message-ID: <185105.rc1285208141@nixpkgs.nixlore.dev>
In-Reply-To: <185105.patch.7d0f35d71e74@nixpkgs.nixlore.dev>
References: <185105@nixpkgs.nixlore.dev> <185105.patch.7d0f35d71e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185105#discussion_r1285208141
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atsi/default.nix b/pkgs/tools/misc/atsi/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "atsi";
> +  version = "0.0.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "queer";
> +    repo = pname;
> +    rev = "0baf045c4de4862943e10d9a7bc28881f4706c71";
> +    sha256 = "sha256-k0kD98MHN6AuX+W8VeiX6ExyaLTTZlE4/+5nQQF/x/g=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
