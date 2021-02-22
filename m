From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Mon, 22 Feb 2021 16:35:40 +0000
Message-ID: <113244.rc580397297@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r580397297
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/sourcehut.xml b/nixos/modules/services/misc/sourcehut/sourcehut.xml
> @@ -0,0 +1,114 @@
> [...]
> +    <link linkend="opt-networking.firewall.allowedTCPPorts">firewall.allowedTCPPorts</link> = [ 22 80 443 ];
> +  };
> +
> +  services.sourcehut = {
> +    <link linkend="opt-services.sourcehut.enable">enable</link> = true;
> +    <link linkend="opt-services.sourcehut.hostName">hostName</link> = "${fqdn}";
> +    <link linkend="opt-services.sourcehut.services">services</link> = [ "meta" "man" "git" ];
> +    <link linkend="opt-services.sourcehut.settings">settings</link> = {

Receive the following error:
```
builder for '/nix/store/f2sgianx63pvqp4ijhyhgpwim0aj6627-nixos-manual-combined.drv' failed with exit code 3; last 10 log lines:
  manual-combined.xml:3848: element link: validity error : IDREF attribute linkend references an unknown ID "opt-services.sourcehut.settings"
    3844    services.sourcehut = {
    3845           <link linkend="opt-services.sourcehut.enable">enable</link> = true;
    3846            <link linkend="opt-services.sourcehut.hostName">hostName</link> = "${fqdn}";
    3847           <link linkend="opt-services.sourcehut.services">services</link> = [ "meta" "man" "git" ];
    3848      <link linkend="opt-services.sourcehut.settings">settings</link> = {
    3849                "sr.ht".environment = "production";
    3850            global-domain = "${fqdn}";
  
  manual-combined.xml fails to validate
```
