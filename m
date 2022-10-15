From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.hostKeys permissions are too open
Date: Sat, 15 Oct 2022 08:11:01 +0000
Message-ID: <194599.c1279691877@nixpkgs.nixlore.dev>
In-Reply-To: <194599@nixpkgs.nixlore.dev>
References: <194599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194599#issuecomment-1279691877
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does your workaround actually work? The problem is that your paths are being copied to the Nix store, which is world-readable and read-only so you can't change the permissions on a given file. If you use `toString ./ssh_host_rsa_key` the file should not be copied anymore.
