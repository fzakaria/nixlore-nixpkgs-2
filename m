From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Sat, 27 Feb 2021 23:00:09 +0000
Message-ID: <114181.rc584202118@nixpkgs.nixlore.dev>
In-Reply-To: <114181.rc581482631@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev> <114181.rc581482631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r584202118
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ring_doorbell/default.nix b/pkgs/development/python-modules/ring_doorbell/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, requests
> +, requests-mock
> +, requests_oauthlib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ring_doorbell";
> +  version = "0.6.2";

Looks like the issue is acknowledged as a bug upstream (https://github.com/tchellomello/python-ring-doorbell/issues/240), I don't think they intended a breaking change, so presumably it'll be fixed in a new release at some point.  From my point of view it seems best to stick on 0.6.2 until that fix comes out, rather than merge a known-buggy version.

I'm not very familiar with the upgrade bot process.  Assuming any changes are viewed by a human, perhaps a TODO comment iwould suffice?
