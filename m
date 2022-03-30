From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `formats.javaProperties`
Date: Wed, 30 Mar 2022 17:18:32 +0000
Message-ID: <166044.rc838787930@nixpkgs.nixlore.dev>
In-Reply-To: <166044.rc836590417@nixpkgs.nixlore.dev>
References: <166044@nixpkgs.nixlore.dev> <166044.rc836590417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166044#discussion_r838787930
X-GitHub-Login: roberth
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

I've looked for tools, but didn't find a suitable one. For example, remarshal focuses on hierarchical semi-structured data, whereas properties are "just" a string map.
If someone knows a good, reasonably quick tool, I'll be happy to merge a replacement. I believe reasonably quick rules out the JVM.
