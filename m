From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:23:27 +0000
Message-ID: <177272.rc979073110@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979073110
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -211,6 +243,71 @@ let
> [...]
> +  remediate_warning = attrs: let
> +    fullMessage = warning: warning.kind + ": " + warning.message;
> +    urlMessage = warning: let
> +      urls = warning.urls or [];
> +    in if builtins.length urls == 1 then
> +      ". For more information, see " + (builtins.head urls)
> +    else
> +      lib.concatMapStringsSep "" (url: "\n  - " + url) urls;

Can we simplify this by always creating a url list with bullet points, instead of treating single urls differently by rendering them inline?
