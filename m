From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Fri, 20 Sep 2024 15:57:18 +0000
Message-ID: <195231.rc1768860387@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r1768860387
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/default.nix b/pkgs/by-name/vi/vikunja-desktop/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "go-vikunja";
> +    repo = "vikunja";
> +    rev = "v${version}";
> +    hash = "sha256-UT2afhjEangilvflmxxahj7pEiJUWxqUL1Eni1JvuRI=";
> +  };
> +
> +  frontend = stdenv.mkDerivation (finalAttrs: {

This is duplicated with the vikunja main package. I wonder if we could resonably abstract this?
