From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Sat, 21 Jan 2023 17:18:20 +0000
Message-ID: <210666.rc1083312970@nixpkgs.nixlore.dev>
In-Reply-To: <210666.rc1082626961@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.rc1082626961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1083312970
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

Yeah that's basically the approach used by upstream `autosuspend`.  The default is built without any extra dependencies, and you can pick from a list of extra features to enable, which are required to do some of the checks like Kodi.
