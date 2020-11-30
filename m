From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Mon, 30 Nov 2020 10:34:04 +0000
Message-ID: <105354.c735701655@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-735701655
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92  if `nscd` is ordered _before_ `sysinit.target` and thus before all other late-boot services and all   services in the activation script are restarted in the same transaction; then it would always be restarted before any services that might blip because of it during startup no?    Running services might still get a blip but i don't know how to avoid that.
