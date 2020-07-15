From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop, element-web: init at 1.7.0
Date: Wed, 15 Jul 2020 12:22:02 +0000
Message-ID: <93134.rc455009246@nixpkgs.nixlore.dev>
In-Reply-To: <93134.rc454564522@nixpkgs.nixlore.dev>
References: <93134@nixpkgs.nixlore.dev> <93134.rc454564522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93134#discussion_r455009246
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -8,12 +8,12 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "vector-im";
>      repo = "riot-desktop";
>      rev = "v${version}";
> -    sha256 = "0l1ih7rkb0nnc79607kkg0k69j9kwqrczhgkqzsmvqxjz7pk9kgn";
> +    sha256 = "1igln0a8inxamknsds524k8k7934frc7jjn6y9bn43d0mq2j2vh4";
>    };
>    electron = electron_7;

The openGL driver is a constant source of troubles when testing new updates, because of the /run/opengl-driver impurity. This should probably be tested by rebuilding the system at this PR revision and boot into it, or in a VM.
