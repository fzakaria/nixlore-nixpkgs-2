From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Sun, 17 Oct 2021 22:20:18 +0000
Message-ID: <141991.c945204768@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-945204768
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tool is pretty cool, but declaring a service "safe" because it uses a bunch of hardening options is quite a stretch. The nix-daemon needs root access for setting up build sandboxes, running builds as separate users and write access to /nix/store. Enabling some of these options and running it as an unprivileged user with capabilitiess is probably feasible, but it won't make it safer, imho. For example, if the nix-daemon is compromised, it can just hijack any binary, shell script or service inside the /nix/store and regain whatever level of privilege it lost due to the hardening
