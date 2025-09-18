From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Thu, 18 Sep 2025 02:24:19 +0000
Message-ID: <121694.c3305166210@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-3305166210
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First up: I'm not really experienced in all this AppArmor stuff. So please correct me if I'm wrong.
> 
> Adding a new AppArmor profile that explicitly allows unprivileged user namespaces for binaries in the nix store is a bad idea, as anyone with user access to the machine can build arbitrary nix derivations that can then match the path in the AppArmor profile...

Nix store paths are protected with root priviledges. Unless you use wildcards on the path, that is not a problem, as any malicious build won't be matched.
