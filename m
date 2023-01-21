From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Sat, 21 Jan 2023 16:39:25 +0000
Message-ID: <210666.rc1083309086@nixpkgs.nixlore.dev>
In-Reply-To: <210666.rc1082626961@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.rc1082626961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1083309086
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,238 @@
> [...]
> +        default = null;
> +        type = nullOr (enum [
> +          "ActiveCalendarEvent"
> +          "ActiveConnection"
> +          "ExternalCommand"
> +          "JsonPath"
> +          "Kodi"
> +          "KodiIdleTime"

could be that our autosuspend doesn't support kodi because that would increase closure size a lot. in that case a disabling kodi support by default and add a second `*-with-kodi` attribute that enables kodi might be a good idea
