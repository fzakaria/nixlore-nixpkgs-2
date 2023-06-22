From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 13:41:21 +0000
Message-ID: <238857.rc1238548999@nixpkgs.nixlore.dev>
In-Reply-To: <238857.rc1238539225@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.rc1238539225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1238548999
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,27 +1,144 @@
> [...]
> +  service = buildGoModule rec {
> +    pname = "pritunl-client-service";
> +    inherit version src;
> +
> +    modRoot = "service";
> +    vendorHash = "sha256-VuJ1giVSDlVFRJOy0UPVYp8j6TCWzXbiTgg4xyMq3dQ=";
> +
> +    nativeBuildInputs = [makeWrapper];

Ok, this was on alejandra.
