From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sun, 06 Mar 2022 00:29:20 +0000
Message-ID: <162624.c1059860276@nixpkgs.nixlore.dev>
In-Reply-To: <162624@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#issuecomment-1059860276
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced on the way configuration is handled but I'm not sure what we should do here, upstream offers very limited ways to pass information efficiently, I have gone to implement an environment variables layer there: <https://github.com/RaitoBezarius/nixexprs/blob/master/pkgs/python-packages/netbox/default-configuration.py> and users can bring their own configuration through `passthru`: <https://github.com/RaitoBezarius/nixexprs/blob/master/pkgs/python-packages/netbox/default.nix#L25-L35> ; no secrets are involved in the file and the rest should rely on proper security features of systemd, e.g. `LoadCredentials` or whatever.

I am not saying to implement this, just wanted to give a heads up for reference.
