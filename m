From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Fri, 17 Nov 2023 12:02:57 +0000
Message-ID: <228051.rc1397170305@nixpkgs.nixlore.dev>
In-Reply-To: <228051.patch.677de6823f30@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev> <228051.patch.677de6823f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051#discussion_r1397170305
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -92,6 +92,8 @@ rec {
>      # Alternative to listsAsDuplicateKeys, converts list to non-list
>      # listToValue :: [IniAtom] -> IniAtom
>      listToValue ? null,
> +    # Whether to use toINI or toINIWithGlobalSection
> +    withGlobalSection ? false,

I am a bit worried that this makes it easy to break modules. If they start out with `ini {}`, the change to `ini { withGlobalSection = true; }` would break all assignments.

And we also can't remove the default here because that would break all uses of `ini {}`...
