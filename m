From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: init at v2.0.2
Date: Mon, 23 Nov 2020 23:13:14 +0000
Message-ID: <104717.c732480099@nixpkgs.nixlore.dev>
In-Reply-To: <104717@nixpkgs.nixlore.dev>
References: <104717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104717#issuecomment-732480099
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: the fix was to provide an explicit yarn.nix, to avoid import-from-derivation - which mkYarnPackage does by default, but nixpkgs disallows.

As a result, the derivation is now a bit more complicated, and comes with a shell script to update the generated yarn.nix.
