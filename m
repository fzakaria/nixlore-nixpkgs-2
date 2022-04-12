From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.4.0 -> 2022.4.1 + fix tests for linux
Date: Tue, 12 Apr 2022 15:57:56 +0000
Message-ID: <167419.rc848605480@nixpkgs.nixlore.dev>
In-Reply-To: <167419.rc848595653@nixpkgs.nixlore.dev>
References: <167419@nixpkgs.nixlore.dev> <167419.rc848595653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167419#discussion_r848605480
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
> @@ -13,10 +13,23 @@ buildGoModule rec {
> [...]
> +    # Workaround for: protocol_test.go:11:
> +    #   lookup protocol-v2.argotunnel.com on [::1]:53: read udp [::1]:51876->[::1]:53: read: connection refused
> +
> +    substituteInPlace "edgediscovery/protocol_test.go" \
> +      --replace "TestProtocolPercentage" "SkipProtocolPercentage"
> +  '';
> +
> +  doCheck = !stdenv.isDarwin;

Done
