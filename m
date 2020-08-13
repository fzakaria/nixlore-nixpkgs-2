From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Thu, 13 Aug 2020 20:03:52 +0000
Message-ID: <94234.rc470215351@nixpkgs.nixlore.dev>
In-Reply-To: <94234.rc470206954@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev> <94234.rc470206954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#discussion_r470215351
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.spacenavd = {
> +      description = "Space Navigator 3D mice driver";
> +      wantedBy = [ "multi-user.target" ];
> +      partOf = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.spacenavd}/bin/spacenavd -d";

I did manage to get spacenav working with this, but it's worth pointing out that spacenav joystick support is in Linux out of the box, and you can disable the annoying mouse movements with this:
```
  services.xserver.inputClassSections = [
    ''
      Identifier "3Dconnexion  SpacePilot PRO "
      MatchProduct "3Dconnexion  SpacePilot PRO "
      Driver "evdev"
      Option "Ignore" "on"
    '' ];

```
But blender doesn't support mouse navigation (openscad does).

- The config file is something which we could potentially capture with nix, but given it's got a gui configurator and it's very floating-point not easy to calculate you just have to try and see what works, we do definitely want to support that.
- Good idea
- I did verify, it works (when it's launched as root, I couldn't make it work non root though :( )
