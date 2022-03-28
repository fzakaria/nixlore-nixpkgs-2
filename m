From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `formats.javaProperties`
Date: Mon, 28 Mar 2022 15:57:07 +0000
Message-ID: <166044.rc836590417@nixpkgs.nixlore.dev>
In-Reply-To: <166044.patch.9a0739cbe2b3@nixpkgs.nixlore.dev>
References: <166044@nixpkgs.nixlore.dev> <166044.patch.9a0739cbe2b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166044#discussion_r836590417
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/java-properties/default.nix b/pkgs/pkgs-lib/formats/java-properties/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +          #    Escape >ascii code points to java escapes,
> +          #    as .properties files are supposed to be
> +          #    encoded in ISO 8859-1. It's an old format.
> +          #    UTF-8 behavior may exist in some apps and
> +          #    libraries, but we can't rely on this in
> +          #    general.
> +
> +          passAsFile = [ "value" ];

if this is going to rely on tools and not be Nix native, why not just expand some of the other auto conversion tools?
Something like https://github.com/dbohdan/remarshal
