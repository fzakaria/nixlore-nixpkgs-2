From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nwg-look: init at v0.2.4
Date: Sat, 09 Sep 2023 06:11:01 +0000
Message-ID: <247157.rc1320493619@nixpkgs.nixlore.dev>
In-Reply-To: <247157.rc1320493272@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev> <247157.rc1320493272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157#discussion_r1320493619
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  vendorHash = "sha256-dev+TV6FITd29EfknwHDNI0gLao7gsC95Mg+3qQs93E=";
> +
> +  # Replace /usr/ directories with the packages output location
> +  # This means it references the correct path
> +  patches = [ ./fix-paths.patch ];
> +
> +  postPatch = ''
> +    sed -i 's|@out@|'"''${out}"'|g' main.go tools.go

I have had a look at using substituteInPlace and I have been unable to get it to work, I can try again but I doubt it would be succesful
