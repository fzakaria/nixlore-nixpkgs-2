From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trimmomatic: init at 0.39
Date: Fri, 08 Sep 2023 20:31:47 +0000
Message-ID: <253909.rc1320312492@nixpkgs.nixlore.dev>
In-Reply-To: <253909.rc1319205031@nixpkgs.nixlore.dev>
References: <253909@nixpkgs.nixlore.dev> <253909.rc1319205031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253909#discussion_r1320312492
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/trimmomatic/default.nix b/pkgs/applications/science/biology/trimmomatic/default.nix
> @@ -0,0 +1,57 @@
> +{ ant
> +, fetchFromGitHub
> +, jdk11_headless
> +, jdk8_headless
> +, jre_minimal

As early as jdk8 was needed in nativeBuildInputs for the code to compile. Later jdk-s did not work. I used jre_minimal to wrap the resulting jar. I experimented with different jdk options to reduce the closure size. jdk8 errored out because of missing jlink binary, so jdk11 was the smallest.

Maybe that's an overkill, and I should just use vanilla jre_minimal without the jdk11 thingy? That will use jdk19 without explicitly mentioning it
