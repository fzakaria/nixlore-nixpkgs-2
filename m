From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/babeld: lock down service
Date: Fri, 18 Sep 2020 20:16:02 +0000
Message-ID: <98187.rc491169754@nixpkgs.nixlore.dev>
In-Reply-To: <98187.rc490962876@nixpkgs.nixlore.dev>
References: <98187@nixpkgs.nixlore.dev> <98187.rc490962876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98187#discussion_r491169754
X-GitHub-Login: mweinelt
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

Isn't this more narrow and thus an improvement?
