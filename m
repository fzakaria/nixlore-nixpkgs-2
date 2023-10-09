From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Let Chrony control/track RTC drift
Date: Mon, 09 Oct 2023 12:07:35 +0000
Message-ID: <259405.rc1350220360@nixpkgs.nixlore.dev>
In-Reply-To: <259405.rc1350151073@nixpkgs.nixlore.dev>
References: <259405@nixpkgs.nixlore.dev> <259405.rc1350151073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259405#discussion_r1350220360
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -218,5 +257,18 @@ in
>            SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @resources" "@clock" "@setuid" "capset" "@chown" ];
>          };
>        };
> +
> +    assertions = [
> +      {
> +        assertion = cfg.enableRTCTrimming && builtins.any (line: (builtins.match "^ *rtcsync" line) != null) (lib.strings.splitString "\n" cfg.extraConfig);

That wouldn't solve the problem that there was no option like that, users might have enabled it in extraConfig and chrony crashes if rtcsync and rtcfile is both specified.
See also the previous review.
