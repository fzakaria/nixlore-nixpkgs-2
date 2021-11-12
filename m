From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levant: init at 0.3.0
Date: Fri, 12 Nov 2021 20:09:23 +0000
Message-ID: <145548.rc748558029@nixpkgs.nixlore.dev>
In-Reply-To: <145548.rc748141901@nixpkgs.nixlore.dev>
References: <145548@nixpkgs.nixlore.dev> <145548.rc748141901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145548#discussion_r748558029
X-GitHub-Login: max-niederman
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

It's actually not. `buildGoModule` [inherits from](https://github.com/NixOS/nixpkgs/blob/2d47affbfb2d961b721a435513710ee7921d3dfd/pkgs/development/go-modules/generic/default.nix#L267) [Go](https://github.com/NixOS/nixpkgs/blob/2d47affbfb2d961b721a435513710ee7921d3dfd/pkgs/development/compilers/go/1.17.nix#L275), which is `platforms.linux ++ platforms.darwin`. I was able to verify this by checking the platforms with `nix-env -qa` with and without the platforms line. Admittedly, I have no idea whether the package would build on Cygwin, other BSDs, or Redox, but that's the platform [Nomad's package uses](https://github.com/NixOS/nixpkgs/blob/2d47affbfb2d961b721a435513710ee7921d3dfd/pkgs/applications/networking/cluster/nomad/generic.nix#L45).
