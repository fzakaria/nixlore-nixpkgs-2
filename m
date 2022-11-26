From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-bear: init at 0.6.1
Date: Sat, 26 Nov 2022 23:16:30 +0000
Message-ID: <203139.rc1032843201@nixpkgs.nixlore.dev>
In-Reply-To: <203139.patch.9ee630a93e2b@nixpkgs.nixlore.dev>
References: <203139@nixpkgs.nixlore.dev> <203139.patch.9ee630a93e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203139#discussion_r1032843201
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pe-bear/default.nix b/pkgs/applications/misc/pe-bear/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [
> +    qtbase
> +  ];
> +
> +  meta = with lib; {
> +    description = "Portable Executable reversing tool with a friendly GUI";
> +    homepage = "https://hshrzd.wordpress.com/pe-bear/";
> +    license = licenses.gpl2Only;

`pe-bear` is apparently based on capstone & https://github.com/hasherezade/bearparser/blob/master/LICENSE
as those are vendored dependencies, I think this should be `[ (pe-bear license) (capstone license) (bearparser license) ]` but I don't recall if there is a precedent for that.
