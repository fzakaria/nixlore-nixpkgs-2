From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add firefox-policies w/ patch
Date: Sat, 24 Oct 2020 21:04:22 +0000
Message-ID: <94898.rc511514201@nixpkgs.nixlore.dev>
In-Reply-To: <94898.patch.55797064b20e@nixpkgs.nixlore.dev>
References: <94898@nixpkgs.nixlore.dev> <94898.patch.55797064b20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94898#discussion_r511514201
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -61,4 +61,37 @@ rec {
> [...]
> +    # instead they provide ESR releases for NSS:
> +    # https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/NSS_Releases
> +    nss = nss_3_44;
> +  };
> +
> +  # apply enterprise-policies.patch so that we can have enterprise policies
> +  # on a pr. profile basis, instead of pr. user or global for the installation.
> +  firefox-policies = firefox.overrideAttrs(old: {

Is there any downside from having this in our default Firefox build? From the patch above I can see that we can select the mode during runtime anyway.
