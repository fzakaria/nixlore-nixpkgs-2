From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Fri, 03 Feb 2023 12:16:57 +0000
Message-ID: <214193.rc1095738097@nixpkgs.nixlore.dev>
In-Reply-To: <214193.rc1095724689@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.rc1095724689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1095738097
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/multipass.nix b/nixos/tests/multipass.nix
> @@ -0,0 +1,42 @@
> [...]
> +let
> +  multipass-image = import ../release.nix {
> +    configuration = {
> +      # Building documentation makes the test unnecessarily take a longer time:
> +      documentation.enable = lib.mkForce false;
> +
> +      # Our tests require `grep` & friends:
> +      environment.systemPackages = with pkgs; [ busybox ];

Fixed, this was actually not required at all any more.
