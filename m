From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 05 Jan 2022 23:02:04 +0000
Message-ID: <150595.rc779194353@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779194353
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
> @@ -1,33 +1,30 @@
> [...]
>  , fixDarwinDylibNames
>  }:
>  
>  let
> -  pname = "qscintilla-qt${if withQt5 then "5" else "4"}";
> -  version = "2.11.6";
> +  pname = "qscintilla-qt5";
> +  version = "2.13.1";

Put this few lines below instead of `inherit pname version;` and you can drop the whole `let` block.
