From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modemmanager: 1.14.2 -> 1.16.6
Date: Thu, 17 Jun 2021 18:12:20 +0000
Message-ID: <127235.rc653821626@nixpkgs.nixlore.dev>
In-Reply-To: <127235.patch.8f4913e58c29@nixpkgs.nixlore.dev>
References: <127235@nixpkgs.nixlore.dev> <127235.patch.8f4913e58c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127235#discussion_r653821626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -1,20 +1,38 @@
> [...]
>  
>    buildInputs = [ glib udev libgudev polkit ppp libmbim libqmi systemd ];
>  
> +  installCheckInputs = [
> +    python3 python3.pkgs.dbus-python python3.pkgs.pygobject3
> +  ];
> +
> +  postPatch = ''

Could you please move this next to the other phase hooks as per https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887?
