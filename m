From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 13:10:37 +0000
Message-ID: <251687.rc1431384692@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1431384692
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -161,9 +160,6 @@ in {
>      })
>      (mkIf cfg.nginx.enable {
>        assertions = [
> -        { assertion = nginx.enable;

how is that unreachable? That if was for services.cryptpad.nginx.enable, and this check for services.nginx.enable

. . .anyway, you force enabled services.nginx in a later commit, so I guess now it really is unreachable.
Okay. I think like ACME this probably ought to be a conscious decision but I don't mind either way
