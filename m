From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: initial package
Date: Wed, 25 Nov 2020 21:04:27 +0000
Message-ID: <104704.rc530641741@nixpkgs.nixlore.dev>
In-Reply-To: <104704.rc528980039@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev> <104704.rc528980039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704#discussion_r530641741
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  inherit pname;
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "wez";
> +    repo = pname;
> +    rev = "${version}";
> +    fetchSubmodules = true;

Assuming that your goal is to remove this line entirely I think this isn't easily possible. The submodule paths are referenced unconditionally, e.g. here: 

https://github.com/wez/wezterm/blob/5fbb6a44002c170dcd20bbc0b0fd38f6fbf6b206/wezterm-font/Cargo.toml#L15
