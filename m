From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpnpass: init at 0.1
Date: Wed, 13 Oct 2021 09:20:38 +0000
Message-ID: <141468.rc727867744@nixpkgs.nixlore.dev>
In-Reply-To: <141468.rc727836651@nixpkgs.nixlore.dev>
References: <141468@nixpkgs.nixlore.dev> <141468.rc727836651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141468#discussion_r727867744
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/alpnpass/default.nix b/pkgs/applications/networking/alpnpass/default.nix
> @@ -0,0 +1,32 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildGoModule {
> +  pname = "alpnpass";
> +  version = "2021-08-09";

I'm aware of that bullet (btw it tells us to append `-unstable` to the name, not prepend it to the version). I think that was written with the scenario in mind where the software is versioned, and you're packaging an unstable snapshot. That is not the case here: there simply are no versions, this commit is not any more or less 'unstable' than any other. 

I'd be happy to adapt this when we arrive at a convention after some more deliberation (i.e. https://discourse.nixos.org/t/brainstorming-for-rfc-pname-and-version/12873), but until that time I prefer `2021-08-09` over `unstable-2021-08-09`.
