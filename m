From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 18:08:53 +0000
Message-ID: <166894.rc842012597@nixpkgs.nixlore.dev>
In-Reply-To: <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r842012597
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,74 @@
> [...]
> +      description = "Envoy reverse proxy";
> +      after = [ "network-online.target" ];
> +      requires = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.envoy}/bin/envoy -c ${validateConfig conf}";
> +        User = "_envoy";
> +        Group = "_envoy";

best to remove these two. if this user/group is configured on the system then they'll be used, which probably won't be the intention of the user?
```suggestion
```

systemd will attempt to allocate a temporary `envoy` user/group automatically if these are not set, adding a hash if necessary to get a unique name.
