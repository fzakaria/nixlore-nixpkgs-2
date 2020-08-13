From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: Fix ExecStop
Date: Thu, 13 Aug 2020 23:08:08 +0000
Message-ID: <95374.rc470296852@nixpkgs.nixlore.dev>
In-Reply-To: <95374.rc470295506@nixpkgs.nixlore.dev>
References: <95374@nixpkgs.nixlore.dev> <95374.rc470295506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95374#discussion_r470296852
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -312,6 +312,7 @@ in {
>          serviceConfig = {
>            Type = "notify";
>            ExecStart = "${binaryNoDaemon} --log-level=${cfg.daemon.logLevel} --system -n --file=${myConfigFile}";
> +          ExecStop = "${binaryNoDaemon} --kill";

no, I am not:
```
  hardware.pulseaudio = {
    support32Bit = true;
    enable = true;
  };
```
