From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Sat, 21 Jan 2023 15:59:41 +0000
Message-ID: <210666.rc1083304943@nixpkgs.nixlore.dev>
In-Reply-To: <210666.rc1082626961@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.rc1082626961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1083304943
X-GitHub-Login: xlambein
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

Seems like Kodi and MPD use Python libraries to do the checks.  However, I can't ensure that they work, because it seems `autosuspend` on nixpkgs was built without the required Python libraries :/ So I'd need to patch that first.  In the meantime, I'll add requirements needed by `xidletime`.
