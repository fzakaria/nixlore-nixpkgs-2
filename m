From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperwork: 2.1.0 -> 2.1.1
Date: Sun, 06 Mar 2022 19:59:33 +0000
Message-ID: <158048.rc820279804@nixpkgs.nixlore.dev>
In-Reply-To: <158048.rc800252823@nixpkgs.nixlore.dev>
References: <158048@nixpkgs.nixlore.dev> <158048.rc800252823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158048#discussion_r820279804
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/paperwork-gtk.nix b/pkgs/applications/office/paperwork/paperwork-gtk.nix
> @@ -27,12 +28,19 @@ let
> [...]
> -  inherit (import ./src.nix { inherit fetchFromGitLab; }) version src sample_documents;
> +  inherit src version;
>    pname = "paperwork";
>  
> +  sample_docs = sample_documents // {
> +    # a trick for the update script
> +    name = "sample_documents";
> +    src = sample_documents;

Nope, although I'd probably would have used a more detailed comment.
