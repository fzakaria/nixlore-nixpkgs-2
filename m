From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 10:32:17 +0000
Message-ID: <104553.rc528314893@nixpkgs.nixlore.dev>
In-Reply-To: <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev> <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#discussion_r528314893
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -60,28 +61,26 @@ in {
>    config = mkIf cfg.enable {
>      assertions = [
>        {
> -        assertion = cfg.pulse.enable -> !config.hardware.pulseaudio.enable;
> -        message = "PipeWire based PulseAudio emulation doesn't use the PulseAudio service";
> +        # TODO: it is also possible to listen on a separate socket in which case
> +        # pipewire and pulse could be run side by side

I don't think we need to support that use-case (at least for now). Seems very advanced/non-standard/etc. to me.
