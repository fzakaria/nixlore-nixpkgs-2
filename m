From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Sat, 14 May 2022 19:02:32 +0000
Message-ID: <163226.rc873063985@nixpkgs.nixlore.dev>
In-Reply-To: <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev> <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#discussion_r873063985
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/persistent-evdev.nix b/nixos/modules/services/misc/persistent-evdev.nix
> @@ -0,0 +1,65 @@
> [...]
> +      description = "Persistent evdev proxy";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        ExecStart = "${pkgs.persistent-evdev}/bin/persistent-evdev.py ${configFile}";
> +        CacheDirectory = "persistent-evdev";
> +        User = "root";

```suggestion
```
that's the default anyway
