From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: 0.7.0 -> 0.10.0
Date: Wed, 07 Dec 2022 13:32:24 +0000
Message-ID: <204725.c1340974227@nixpkgs.nixlore.dev>
In-Reply-To: <204725@nixpkgs.nixlore.dev>
References: <204725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204725#issuecomment-1340974227
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to add the patcher here since Airshipper doesn't bundle a Nix expression for patching anymore (better for us). You can just copy the patcher from the flake and use it here I believe (https://gitlab.com/veloren/airshipper/-/blob/master/flake.nix#L40-57). And wrap the airshipper binary so that `VELOREN_PATCHER` is set to the patcher script.
