From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Thu, 27 May 2021 08:32:26 +0000
Message-ID: <124506.rc640404473@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc640233242@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc640233242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r640404473
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    "--enable-vty-group=frrvty"
> +    "--enable-snmp"
> +    "--enable-multipath=64"
> +  ];
> +
> +  postInstall = ''
> +    substituteInPlace $out/libexec/frr/frr-reload --replace /usr/lib/frr/ $out/libexec/frr/
> +  '';

I think it can. Why is postPatch preferred?
