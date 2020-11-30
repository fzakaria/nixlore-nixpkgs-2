From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: init at 2.6.2
Date: Mon, 30 Nov 2020 13:11:19 +0000
Message-ID: <105402.rc532585328@nixpkgs.nixlore.dev>
In-Reply-To: <105402.rc532303222@nixpkgs.nixlore.dev>
References: <105402@nixpkgs.nixlore.dev> <105402.rc532303222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105402#discussion_r532585328
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/crow-translate/default.nix b/pkgs/applications/misc/crow-translate/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    rev = version;
> +    sha256 = "04bmdfcjnw0gm64r4fnqyvvsf1i9gl9212i80bvbn0d238bpyang";
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./dont-fetch-external-libs.patch;
> +      inherit singleapplication qtaskbarcontrol qhotkey qonlinetranslator;

Unlikely, moreover, it doesn't make much sense, since it's just c++ sources library, that is nothing more than fetchFromGitHub. Secondly, the upstream clearly pins those libraries to specific rev/tag.
