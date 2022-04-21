From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Thu, 21 Apr 2022 17:02:02 +0000
Message-ID: <110270.c1105474045@nixpkgs.nixlore.dev>
In-Reply-To: <110270@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#issuecomment-1105474045
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed this PR and created #167319.

The main difference is the configuration is split into `repos`/`scanPath` and `settings`. <https://github.com/NixOS/nixpkgs/blob/9e777a4791ad1e1b750e0dc175b84b566ad3d2f9/nixos/modules/services/web-servers/nginx/cgit.nix#L72-L107>

This ensures that the options are in the correct order in the cgitrc. <https://github.com/NixOS/nixpkgs/blob/9e777a4791ad1e1b750e0dc175b84b566ad3d2f9/nixos/modules/services/web-servers/nginx/cgit.nix#L19-L38>

Also the FastCGI params are moved to `services.nginx.virtualHosts.<name>.locations.<name>.fastcgiParams` instead of `extraConfig`.

A location prefix is unsupported, but should we move to #167319 or should I try to merge my changes into this?
