From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx + systemd confinement broken recently
Date: Tue, 01 Sep 2020 18:47:53 +0000
Message-ID: <96840.c685064241@nixpkgs.nixlore.dev>
In-Reply-To: <96840@nixpkgs.nixlore.dev>
References: <96840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96840#issuecomment-685064241
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that this is the case with @ju1m yesterday: forcing `systemd.services.nginx.serviceConfig.ExecReload` value to a single item fixes it, back to a list with trivial values breaks again.

So the construction of the package list is not resilient enough to list values - ju1m provided a fix for me to try, which looks good to me but I didn't take time to test yet:
```diff
diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
index 0a400f1d535..2927d424a8a 100644
--- a/nixos/modules/security/systemd-confinement.nix
+++ b/nixos/modules/security/systemd-confinement.nix
@@ -135,7 +135,7 @@ in {
           ];
           execPkgs = lib.concatMap (opt: let
             isSet = config.serviceConfig ? ${opt};
-          in lib.optional isSet config.serviceConfig.${opt}) execOpts;
+          in lib.flatten (lib.optional isSet config.serviceConfig.${opt})) execOpts;
           unitAttrs = toplevelConfig.systemd.units."${name}.service";
           allPkgs = lib.singleton (builtins.toJSON unitAttrs);
           unitPkgs = if fullUnit then allPkgs else execPkgs;
```

one of us will probably open a PR sooner or later
