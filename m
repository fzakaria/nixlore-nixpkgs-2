From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concourse-bin: init at 6.5.1
Date: Sat, 29 Aug 2020 20:53:36 +0000
Message-ID: <96637.rc479689182@nixpkgs.nixlore.dev>
In-Reply-To: <96637.patch.fdd13b18bfc2@nixpkgs.nixlore.dev>
References: <96637@nixpkgs.nixlore.dev> <96637.patch.fdd13b18bfc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96637#discussion_r479689182
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/concourse-bin/default.nix b/pkgs/development/tools/continuous-integration/concourse-bin/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "6.5.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-amd64.tgz";
> +    sha256 = "ec0ed4a68a7221edea8ded0f569655298419ef4de8f9193b59dcd5098a4a360c";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

I don't think you need to explicitly list the phases like this - I'm guessing you're intending to exclude buildPhase? Is there a Makefile in this release tarball? If there's no Makefile then the buildPhase won't do anything
