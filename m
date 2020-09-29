From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Tue, 29 Sep 2020 17:40:02 +0000
Message-ID: <98917.rc496922002@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r496922002
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  ##### implementation
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.logDir}' - root root - -"

`LogsDirectory=klipper` (if we can restrict `logDir` to `/var/log`, if we want it at all).
