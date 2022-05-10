From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eventlet: disable failing test
Date: Tue, 10 May 2022 13:31:17 +0000
Message-ID: <172236.rc869240223@nixpkgs.nixlore.dev>
In-Reply-To: <172236.patch.b8f84c3d1828@nixpkgs.nixlore.dev>
References: <172236@nixpkgs.nixlore.dev> <172236.patch.b8f84c3d1828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172236#discussion_r869240223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
> @@ -59,6 +59,8 @@ buildPythonPackage rec {
>      "test_patcher_existing_locks_locked"
>      # broken with pyopenssl 22.0.0
>      "test_sendall_timeout"
> +    # broken on aarch64 (unclear if actual issue or not)

Please make this conditional on aarch64.
