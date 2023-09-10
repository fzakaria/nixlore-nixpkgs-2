From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Sun, 10 Sep 2023 19:16:06 +0000
Message-ID: <253548.rc1320847828@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320757484@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320757484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1320847828
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-C878ABs978viVtIuv3fPn2F2anOg2GB/+f5jaCO13tc=";
> +  };
> +  preBuild = ''
> +    ${tailwindcss}/bin/tailwindcss -i static/tailwind.css -o static/app.css -m
> +  '';
> +  vendorHash = "sha256-u5N7aI9RIQ3EmiyHv0qhMcKkvmpp+5G7xbzdQcbhybs=";
> +  meta = with lib; {
> +    description = "An alternative frontend for Imgur";

I thought `mainProgram` is only important if the main executable is different from the attribute name.
Is there any other use for `mainProgram` other than `nix run`, that can't default to the attribute name?
