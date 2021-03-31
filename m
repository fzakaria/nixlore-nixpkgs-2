From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/privacyidea: use envsubst to avoid leaking secrets to the store
Date: Wed, 31 Mar 2021 10:31:36 +0000
Message-ID: <116639.rc604782521@nixpkgs.nixlore.dev>
In-Reply-To: <116639.patch.4a4f7dfb7714@nixpkgs.nixlore.dev>
References: <116639@nixpkgs.nixlore.dev> <116639.patch.4a4f7dfb7714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116639#discussion_r604782521
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/privacyidea.nix b/nixos/tests/privacyidea.nix
> @@ -29,6 +35,12 @@ import ./make-test-python.nix ({ pkgs, ...} : rec {
>      machine.start()
>      machine.wait_for_unit("multi-user.target")
>      machine.succeed("curl --fail http://localhost | grep privacyIDEA")
> +    machine.succeed(

`grep "SECRET_KEY = 'testing'" /var/lib/privacyidea/privacyidea.cfg`?
