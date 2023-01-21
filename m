From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: add LoadCredential option
Date: Sat, 21 Jan 2023 14:09:56 +0000
Message-ID: <211559.rc1083294161@nixpkgs.nixlore.dev>
In-Reply-To: <211559.rc1081159692@nixpkgs.nixlore.dev>
References: <211559@nixpkgs.nixlore.dev> <211559.rc1081159692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211559#discussion_r1083294161
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -148,7 +159,8 @@ in
>                  };
>              in
>              "${cfg.package}/bin/nomad agent -config=/etc/nomad.json -plugin-dir=${pluginsDir}/bin" +
> -            concatMapStrings (path: " -config=${path}") cfg.extraSettingsPaths;
> +            concatMapStrings (path: " -config=${path}") cfg.extraSettingsPaths +
> +            concatMapStrings (path: " -config=\${CREDENTIALS_DIRECTORY}/${lib.last (lib.splitString "/" path)}") (lib.attrValues cfg.credentials);

thanks, I see.
