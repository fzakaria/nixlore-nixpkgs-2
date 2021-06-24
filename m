From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Thu, 24 Jun 2021 05:54:03 +0000
Message-ID: <127389.c867356067@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-867356067
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built it via
```nix
{
  mkDerivation, lib,
  extra-cmake-modules,
  libksysguard, libnl, lm_sensors, networkmanager-qt
}:

mkDerivation {
  name = "ksystemstats";
  NIX_CFLAGS_COMPILE = [ "-I${libksysguard.bin}/share" ];
  nativeBuildInputs = [ extra-cmake-modules ];
  buildInputs = [ libksysguard libnl lm_sensors networkmanager-qt ];
}
```

Seems like this is a dbus service, which should be started somehow

Edit: nevermind, it supports socket activation
