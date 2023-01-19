From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: add LoadCredential option
Date: Thu, 19 Jan 2023 11:52:08 +0000
Message-ID: <211559.rc1081159692@nixpkgs.nixlore.dev>
In-Reply-To: <211559.patch.6c46078aadb9@nixpkgs.nixlore.dev>
References: <211559@nixpkgs.nixlore.dev> <211559.patch.6c46078aadb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211559#discussion_r1081159692
X-GitHub-Login: NickCao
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

The name of the loaded credential is `${key}`, not the last component of the origin path.
