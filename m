From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Fri, 21 Jan 2022 16:57:14 +0000
Message-ID: <144590.c1018687779@nixpkgs.nixlore.dev>
In-Reply-To: <144590@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-1018687779
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applying your patch as-is gives

Sorry, my bad.

I think the problem is, that setting `defaultGateway` does this
```nix
systemd.network.networks."40-${i.name}".routes = mkDefault [
  {
    routeConfig = {
      Gateway = gateway;
      GatewayOnLink = false;
    };
  }
];
```
while the code I added (if `networking.interfaces.<name>.ipv4.routes` is not set) does this:
```nix
systemd.network.networks."40-${i.name}".routes = [ ];
```
(If I understand the code correctly).
This means that the latter overrides the former. Can we just remove the `mkDefault` above, so the two lists are merged?
Like this:
```patch
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -66,7 +66,7 @@ in
           let gateway = optional (cfg.defaultGateway != null && (cfg.defaultGateway.address or "") != "") cfg.defaultGateway.address
             ++ optional (cfg.defaultGateway6 != null && (cfg.defaultGateway6.address or "") != "") cfg.defaultGateway6.address;
           in optionalAttrs (gateway != [ ]) {
-            routes = override [
+            routes = [
               {
                 routeConfig = {
                   Gateway = gateway;
```
