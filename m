From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trf: init at 4.09.1
Date: Sun, 19 Mar 2023 13:00:28 +0000
Message-ID: <221969.rc1141355592@nixpkgs.nixlore.dev>
In-Reply-To: <221969.rc1141346112@nixpkgs.nixlore.dev>
References: <221969@nixpkgs.nixlore.dev> <221969.rc1141346112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221969#discussion_r1141355592
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/trf/default.nix b/pkgs/applications/science/biology/trf/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "trf";
> +  version = "4.09.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Benson-Genomics-Lab";
> +    repo = pname;

`repo = pname;` is not a good practice (although widely used), since `repo` and `pname` are not the same semantically. For example, you can override `pname` to whatever, but in such case `repo` will be broken.
