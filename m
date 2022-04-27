From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 14:00:34 +0000
Message-ID: <170583.rc859838529@nixpkgs.nixlore.dev>
In-Reply-To: <170583.rc859792271@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.rc859792271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859838529
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -324,6 +325,65 @@ rec {
> [...]
> +
> +     Example:
> +       ''
> +         ${toShellVar foo "some string"}
> +         [[ "$foo" == "some string" ]]
> +       ''
> +  */
> +  toShellVar = name: value:

> Or `isValidPosixName`

That's a convenient coincidence.
Let's go with that. It solves the little collision in our terminology here, without long names. I agree "assignment" is a bit cumbersome.
