From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ability to configure executable for redshift service
Date: Tue, 03 Nov 2020 00:00:25 +0000
Message-ID: <99019.c720793666@nixpkgs.nixlore.dev>
In-Reply-To: <99019@nixpkgs.nixlore.dev>
References: <99019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99019#issuecomment-720793666
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sumnerevans This is all that's required for that to work:
```diff
diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
index 21b0b33553a..77a5eb3b32b 100644
--- a/nixos/modules/services/x11/redshift.nix
+++ b/nixos/modules/services/x11/redshift.nix
@@ -114,7 +114,7 @@ in {
       partOf = [ "graphical-session.target" ];
       serviceConfig = {
         ExecStart = ''
-          ${cfg.package}/bin/redshift \
+          ${cfg.package}${cfg.package.binaryPath or "/bin/redshift"} \
             -l ${providerString} \
             -t ${toString cfg.temperature.day}:${toString cfg.temperature.night} \
             -b ${toString cfg.brightness.day}:${toString cfg.brightness.night} \
```

With this you could set this in your `configuration.nix`:
```nix
{ pkgs, ... }: {
  services.redshift.package = pkgs.redshift // { binaryPath = "/bin/redshift-gtk"; };
}
```

@jhgarner Yeah discoverability won't be great with this. So I think the current approach might be better after all.

In addition, what we need here is different than the shell packages I talked about above: The shell packages have one canonical binary path, meaning users shouldn't ever need to change that binary path. However in redshift's case, there are multiple binaries, and users are expected to switch between them. This is another reason for making this a separate option.

I'll just go ahead and merge this now, I think there are good enough reasons for doing so.
