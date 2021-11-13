From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-snap: init at 1.7.3
Date: Sat, 13 Nov 2021 08:49:22 +0000
Message-ID: <144177.rc748700007@nixpkgs.nixlore.dev>
In-Reply-To: <144177.patch.b930e3fe5265@nixpkgs.nixlore.dev>
References: <144177@nixpkgs.nixlore.dev> <144177.patch.b930e3fe5265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144177#discussion_r748700007
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-snap/default.nix b/pkgs/tools/filesystems/btrfs-snap/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    mkdir -p $out/bin
> +    cp * $out/bin/
> +    wrapProgram $out/bin/btrfs-snap --prefix PATH : ${lib.makeBinPath [ btrfs-progs ]}
> +  '';
> +  meta = with lib; {
> +    description = "btrfs-snap creates and maintains the history of snapshots of btrfs filesystems.";
> +    homepage = "https://github.com/jf647/btrfs-snap";
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus ? Please precise, and if necessary, ask upstream to clarify.
