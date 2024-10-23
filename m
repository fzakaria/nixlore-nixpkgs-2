From: "rcerc" <rcerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: Always provide a first configuration file argument
Date: Wed, 23 Oct 2024 17:19:26 +0000
Message-ID: <243747.c2432924317@nixpkgs.nixlore.dev>
In-Reply-To: <243747@nixpkgs.nixlore.dev>
References: <243747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243747#issuecomment-2432924317
X-GitHub-Login: rcerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, I sadly do not remember my exact use case when I filed this PR. Still, `configFile.path` is null by default without any warning. (This appears to be intentional because [L46](https://github.com/NixOS/nixpkgs/blob/89172919243df199fe237ba0f776c3e3e3d72367/nixos/modules/services/networking/supplicant.nix#L46) explicitly checks for it.) Some users might set `extraConf` instead of bothering with a file and bump into the runtime error.
