From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Sun, 27 Sep 2020 17:00:33 +0000
Message-ID: <98917.rc495592979@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r495592979
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -0,0 +1,47 @@
> [...]
> +        description = ''
> +          Configuration for Klipper. See <documentation xlink:href="https://www.klipper3d.org/Overview.html#configuration-and-tuning-guides"/>
> +          for supported values.
> +        '';
> +      };
> +
> +      logDir = mkOption {
> +        type = types.path;

I think this should be `types.str` so that the log dir isn't imported into the store.

```suggestion
        type = types.str;
```
