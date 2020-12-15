From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Tue, 15 Dec 2020 13:56:15 +0000
Message-ID: <106453.rc543360544@nixpkgs.nixlore.dev>
In-Reply-To: <106453.patch.b26cb68b4781@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.patch.b26cb68b4781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r543360544
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/clamav-unofficial-sigs.nix b/nixos/modules/services/security/clamav-unofficial-sigs.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.clamav-unofficial-sigs = {
> +      startAt = "hourly";
> +      description = "Update unofficial ClamAV signatures";
> +
> +      serviceConfig = {

I think the [upstream unit](https://github.com/extremeshok/clamav-unofficial-sigs/blob/master/systemd/clamav-unofficial-sigs.service) would greatly benefit from your work here. Worst case scenario, call it free review from the upstream project :smile: 

If you're able to submit a PR and have upstream merge it, you could utilize the upstream unit (via `systemd.packages`) and we can stay in sync with upstream. Ideally we have these sorts of changes land upstream instead of every distros downstream service.
