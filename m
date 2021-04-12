From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network: allow configuring tempaddr for undeclared interfaces
Date: Mon, 12 Apr 2021 19:42:01 +0000
Message-ID: <118037.rc611904929@nixpkgs.nixlore.dev>
In-Reply-To: <118037.patch.4c4ac4bb20aa@nixpkgs.nixlore.dev>
References: <118037@nixpkgs.nixlore.dev> <118037.patch.4c4ac4bb20aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118037#discussion_r611904929
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
> @@ -11,6 +11,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
>      # Remove the interface configuration provided by makeTest so that the
>      # interfaces are all configured implicitly
>      { client = { ... }: { networking.interfaces = lib.mkForce {}; };
> +      client_no_privacy_extensions = { ... }: { networking.interfaces = lib.mkForce {}; networking.ipv6PrivacyExtensions = "disabled"; };

This appears to be unused... am I missing something? Also, can you break this line?
