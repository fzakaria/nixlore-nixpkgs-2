From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 10 Apr 2023 15:41:57 +0000
Message-ID: <197547.rc1161831086@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1158928603@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1158928603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1161831086
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -461,9 +487,13 @@ rec {
>          imports = m.require or [] ++ m.imports or [];
>          options = {};
>          config = addFreeformType (removeAttrs m ["_file" "key" "disabledModules" "require" "imports" "freeformType"]);

I've removed `class` as a keyword from the shorthand syntax. I think we want to preserve the old syntax for "data-like" usage, but not for "module-like" usage. Stealing `class` would probably case some undue breakage otherwise.
