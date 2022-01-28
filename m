From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 21:55:25 +0000
Message-ID: <157046.rc794913885@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794913885
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,476 @@
> [...]
> +    # allow both the Server and the Client use it to find the socket
> +    # for communication.
> +    environment.etc."headscale/config.yaml".source = configFile;
> +
> +    users.groups.headscale = mkIf (cfg.group == "headscale") { };
> +
> +    users.users = optionalAttrs (cfg.user == "headscale") {
> +      headscale = {

```suggestion
    users.users.headscale = mkIf (cfg.user == "headscale") {
```
