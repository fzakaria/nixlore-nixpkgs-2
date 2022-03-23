From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: pin config file to known path
Date: Wed, 23 Mar 2022 09:25:35 +0000
Message-ID: <165326.rc833036080@nixpkgs.nixlore.dev>
In-Reply-To: <165326.rc832978664@nixpkgs.nixlore.dev>
References: <165326@nixpkgs.nixlore.dev> <165326.rc832978664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165326#discussion_r833036080
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -211,7 +213,7 @@ in
>          wantedBy = [ "multi-user.target" ];
>  
>          serviceConfig =
> -          { ExecStart = "${pkgs.hostapd}/bin/hostapd ${configFile}";
> +          { ExecStart = "${pkgs.hostapd}/bin/hostapd /etc/hostapd/hostapd.conf";

> this also requires a restartTriggers entry for configFile, otherwise hostpad will not be restarted when the config file changes.

Thanks I will update it.

> not very enthused by making stuff globally accessible though to be honest.

I have seen this trend in other packages as well and thought it could be useful for `hostapd` as well. Is there any downside in making them globally accessible?

> would be much nicer if there was some kind of (interactive?) nix-diff that takes two derivations and a path, then diffs the closures of that path in both inputs.

I tried `nix-diff` and it works okay, but of course it is easier to just use `diff -u` on the resulting builds.

I am not too invested in this, but I think that all packages should follow the same guideline, whatever that may be.
