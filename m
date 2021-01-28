From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oci-containers: Remove dependency on system.path
Date: Thu, 28 Jan 2021 20:04:48 +0000
Message-ID: <111033.rc566373339@nixpkgs.nixlore.dev>
In-Reply-To: <111033.patch.ede24160fc86@nixpkgs.nixlore.dev>
References: <111033@nixpkgs.nixlore.dev> <111033.patch.ede24160fc86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111033#discussion_r566373339
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -233,7 +233,8 @@ let
>        StandardOutput = "null";
>        StandardError = "null";
>        ExecStart = concatStringsSep " \\\n  " ([
> -        "${config.system.path}/bin/${cfg.backend} run"
> +        ''${pkgs.bash}/bin/sh -c "''

I suggest using
```nix
{
  systemd.serivces.*.script = ''
    exec ...
  '';
}
```

instead
