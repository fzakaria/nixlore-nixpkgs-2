From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stop premature warnings, including `nix.settings` migration
Date: Mon, 21 Mar 2022 13:00:17 +0000
Message-ID: <163451.rc831076777@nixpkgs.nixlore.dev>
In-Reply-To: <163451.patch.1eb627c4cf62@nixpkgs.nixlore.dev>
References: <163451@nixpkgs.nixlore.dev> <163451.patch.1eb627c4cf62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163451#discussion_r831076777
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -904,6 +904,34 @@ rec {
> [...]
> +    /*
> +      Options intended for reading by user modules/configuration should set this
> +      to false.
> +
> +      Usually the user modules don't read the option and we want to hold nixpkgs
> +      itself to a high standard immediately.
> +      */
> +    warnWhenRead ? true

This feels like a kludge to me. While I agree that we should hold nixpkgs to a higher standard it seems that this is bound to have false positive because "intended for reading by user modules" isn't a well defined concept. And if this is going to have false-positives what is the point of this change.

I understand that we don't have a great way to tell where the reader is but maybe this would be better suited by a lint on the nixpkgs repo. But I don't think we have any tools that can reliably statically detect accesses to a particular path.

But basically since 1. It doesn't catch writes and 2. it will have false positives I'm tempted to prefer that we don't try to be smart here and just don't warn.
