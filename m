From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/babeld: lock down service
Date: Wed, 21 Oct 2020 09:39:09 +0000
Message-ID: <98187.rc509136440@nixpkgs.nixlore.dev>
In-Reply-To: <98187.rc490962876@nixpkgs.nixlore.dev>
References: <98187@nixpkgs.nixlore.dev> <98187.rc490962876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98187#discussion_r509136440
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/babeld.nix b/nixos/modules/services/networking/babeld.nix
> @@ -87,9 +87,38 @@ in
>        description = "Babel routing daemon";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> -      serviceConfig.ExecStart = "${pkgs.babeld}/bin/babeld -c ${configFile}";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.babeld}/bin/babeld -c ${configFile} -I /run/babeld/babeld.pid -S /var/lib/babeld/state";
> +        DeviceAllow = [ "/dev/null" "/dev/urandom" ];

My concern here is that the user is still able to see those devices and we must keep whitelisting them? With `PrivateDevices` the process would just get a "standard" layout of /dev without us having to care about which devices they try to access as none of them should be able to cause harm.
