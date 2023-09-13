From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Wed, 13 Sep 2023 09:39:08 +0000
Message-ID: <245844.rc1324253931@nixpkgs.nixlore.dev>
In-Reply-To: <245844@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#discussion_r1324253931
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexbinhex/default.nix b/pkgs/tools/misc/hexbinhex/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "hexbinhex";
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dj-on-github";
> +    repo = "${pname}";

sometimes pname is overriden, so please keep `repo = "hexbinhex";` to avoid unwanted propagation of overriden pnames
