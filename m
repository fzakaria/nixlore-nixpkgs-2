From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sat, 07 Jan 2023 05:56:39 +0000
Message-ID: <186810.rc1063958626@nixpkgs.nixlore.dev>
In-Reply-To: <186810.rc1059694695@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev> <186810.rc1059694695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1063958626
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, go
> +, bash
> +}:
> +
> +let
> +  pname = "windmill";
> +  version = "1.56.1";
> +  fullSrc = fetchFromGitHub {

Cannot inline this as we need one file from `fullSrc` later. `sourceRoot` does not work as we need to move the frontend files to the top level. Let me know if there is a more elegant solution.
