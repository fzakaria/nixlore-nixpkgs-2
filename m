From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trafficserver: avoid builtins.readFile
Date: Wed, 22 Sep 2021 19:24:35 +0000
Message-ID: <138964.c925249019@nixpkgs.nixlore.dev>
In-Reply-To: <138964@nixpkgs.nixlore.dev>
References: <138964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138964#issuecomment-925249019
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe converting the YAML configuration to JSON beforehand and importing it as a file bundled in Nixpkgs would make future updates easier and also avoid creating a derivation? But it's currently only a few lines of configuration, so it could be dealt with at a later point in time.

Leaving the settings unspecified shouldn't result in an error, but would still be undesirable because it would deviate from the defaults. For `logging.yaml`, it would disable logging. As for `ip_allow.yaml`, it would allow anyone to send requests that manipulate HTTP caches on the server.
