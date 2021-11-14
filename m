From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levant: init at 0.3.0
Date: Sun, 14 Nov 2021 21:23:47 +0000
Message-ID: <145548.rc748911516@nixpkgs.nixlore.dev>
In-Reply-To: <145548.rc748141901@nixpkgs.nixlore.dev>
References: <145548@nixpkgs.nixlore.dev> <145548.rc748141901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145548#discussion_r748911516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/levant/default.nix b/pkgs/applications/networking/cluster/levant/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An open source templating and deployment tool for HashiCorp Nomad jobs";
> +    homepage = "https://github.com/hashicorp/levant";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ max-niederman ];
> +    platforms = platforms.unix;

buildGoModule should not set platforms.unix or Linux + Darwin. The same is true for equivalent python and rust function. If those package sets ever support another platform we don't want to update hundreds of packages which just work on the new platform.
