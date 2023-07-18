From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: add support for geolocation databases
Date: Tue, 18 Jul 2023 09:03:19 +0000
Message-ID: <244129.c1639827687@nixpkgs.nixlore.dev>
In-Reply-To: <244129@nixpkgs.nixlore.dev>
References: <244129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244129#issuecomment-1639827687
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend adding a NixOS module as an alternative or making some modifications to the upstream unit files. Here are the reasons:

dae relies on a geolocation database at runtime. If it cannot be found in hardcoded absoluted path or xdg data dir (May not exist?) it fails to start. This may be hard to handle if install the service directly. See https://github.com/daeuniverse/dae/blob/242bc19e4a8e4d052cb45ab37b76dc556ce692fe/common/assets/assets.go#L71 and https://github.com/NixOS/nixpkgs/issues/81138.
