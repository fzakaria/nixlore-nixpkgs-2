From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Mon, 10 Jan 2022 12:26:18 +0000
Message-ID: <152518.rc781147373@nixpkgs.nixlore.dev>
In-Reply-To: <152518.patch.7b74a76d9b8d@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.patch.7b74a76d9b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r781147373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +  dontWrapGApps = true;
>  
> -    license = lib.licenses.gpl2Plus;
> +  /*
> +  gnc-fq-* are cli utils that come with GnuCash to help with financial quote sources.
> +  They rely on Perl libraries, hence the Perl wrapping ceremony.
> +  gnucash itself is being wrapped using all of the args constructed for wrapGAppsHook.
> +  */

```suggestion
  # gnc-fq-* are cli utils written in Perl hence the extra wrapping
  # gnucash itself is being wrapped using all of the args constructed for wrapGAppsHook.
```
