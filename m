From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loganalyzer: init at 23.5.1
Date: Tue, 23 May 2023 13:11:24 +0000
Message-ID: <232631.rc1202305687@nixpkgs.nixlore.dev>
In-Reply-To: <232631.rc1202287280@nixpkgs.nixlore.dev>
References: <232631@nixpkgs.nixlore.dev> <232631.rc1202287280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232631#discussion_r1202305687
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/loganalyzer/default.nix b/pkgs/development/tools/loganalyzer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname appname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "pbek";
> +    repo = "loganalyzer";
> +    rev = "v${version}";
> +    fetchSubmodules = true;

(Hah, I didn't even know someone packaged it. 😁)
Hm, that would be unreliable, because I only test with the version I pin the sub-module to. There could be breaking API changes.
