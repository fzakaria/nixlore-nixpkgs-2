From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Expose more config.php options via Nix module
Date: Sun, 12 Jun 2022 13:57:03 +0000
Message-ID: <171220.rc895179202@nixpkgs.nixlore.dev>
In-Reply-To: <171220.rc876293053@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev> <171220.rc876293053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220#discussion_r895179202
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -268,7 +268,14 @@ in {
>      };
> 
> -    config = {
> +    config = let
> +      uiClashWarning = ''
> +        <warning>
> +          <para>Setting this option will prevent changing this via the
> +          Nextcloud UI, but it will still appear editable in the UI.</para>

Some software really wants to be configured via the ui. We do something similarly hacky with the [nzbget](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/services/misc/nzbget.nix) module... but the module is tiny, the code is easy to understand, and overall it is a pretty simple piece of software compared to `nextcloud`. Not directly comparable, but maybe my comments provide at least a little bit of value.

:man_shrugging:
