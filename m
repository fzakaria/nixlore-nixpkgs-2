From: "flmuel" <flmuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix invalid PLUGIN_AUTH_PAM value
Date: Sun, 06 Feb 2022 14:14:21 +0000
Message-ID: <145159.c1030840960@nixpkgs.nixlore.dev>
In-Reply-To: <145159@nixpkgs.nixlore.dev>
References: <145159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145159#issuecomment-1030840960
X-GitHub-Login: flmuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please merge hehe :)
if anyone else stumble across this issue here is a quick fix for shell.nix env:
```nix
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "project-env";

  mariadbFixed = pkgs.mariadb.overrideAttrs (oldAttrs: rec {
    cmakeFlags = (oldAttrs.cmakeFlags or []) ++ [
      "-DPLUGIN_AUTH_PAM=NO"
    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
      "-DPLUGIN_AUTH_PAM=NO"
      "-DPLUGIN_AUTH_PAM_V1=NO"
    ];
  });

  propagatedBuildInputs = [
    mariadbFixed
  ];

  env = buildEnv { name = name; paths = propagatedBuildInputs; };
}
```
