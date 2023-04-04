From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkov: 2.3.96 -> 2.3.150
Date: Tue, 04 Apr 2023 07:20:55 +0000
Message-ID: <224586.rc1156832270@nixpkgs.nixlore.dev>
In-Reply-To: <224586.patch.0e79b157e14b@nixpkgs.nixlore.dev>
References: <224586@nixpkgs.nixlore.dev> <224586.patch.0e79b157e14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224586#discussion_r1156832270
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
> @@ -6,49 +6,50 @@
> [...]
> -          hash = "sha256-SWYVtOqEI20Y4NKGEi3nSGmmDg+H4sfsZ4f/KGxINhs=";
> +      cyclonedx-python-lib = super.cyclonedx-python-lib.overridePythonAttrs (oldAttrs: rec {
> +        version = "2.7.1";
> +        src = fetchFromGitHub {
> +          owner = "CycloneDX";
> +          repo = "cyclonedx-python-lib";
> +          rev = "v${version}";
> +          hash = "sha256-c/KhoJOa121/h0n0GUazjUFChnUo05ThD+fuZXc5/Pk=";

override cyclonedx-python-lib version, 4.0.0 is unsupported by checkov-2.3.150. There seems to be no other better way.
