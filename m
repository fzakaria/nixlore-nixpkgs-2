From: "chandradeepdey" <chandradeepdey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sun, 11 Oct 2020 14:52:53 +0000
Message-ID: <98299.rc502925733@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc496440859@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc496440859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r502925733
X-GitHub-Login: chandradeepdey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -337,6 +345,8 @@ let
>          (''
>            # Account management.
>            account required pam_unix.so
> +          ${optionalString cfg.enableHomed
> +            "-account [success=1 default=ignore] ${pkgs.systemd}/lib/security/pam_systemd_home.so"}

> I would suggest either patching systemd or following [systemd/systemd#16906 (comment)](https://github.com/systemd/systemd/issues/16906#issuecomment-692088553) for minimum (one) loopholes.

patching systemd would be just removing [L836](https://github.com/systemd/systemd/blob/092f5d2ed34e0a72995cd6808ba7bf1c535561ec/src/home/pam_systemd_home.c#L836) and [L837](https://github.com/systemd/systemd/blob/092f5d2ed34e0a72995cd6808ba7bf1c535561ec/src/home/pam_systemd_home.c#L837). Then you can follow https://github.com/systemd/systemd/issues/16906#issuecomment-683439776 (this is a different comment from the one quoted above).
