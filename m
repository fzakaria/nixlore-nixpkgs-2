From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: init at 2.6.2
Date: Mon, 30 Nov 2020 01:26:21 +0000
Message-ID: <105402.rc532303222@nixpkgs.nixlore.dev>
In-Reply-To: <105402.patch.ecb69e4a1a2f@nixpkgs.nixlore.dev>
References: <105402@nixpkgs.nixlore.dev> <105402.patch.ecb69e4a1a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105402#discussion_r532303222
X-GitHub-Login: SuperSandro2000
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

Could those libs be used in other packages? If so please create one package for each of them. This can be done in this PR but in different commits.
