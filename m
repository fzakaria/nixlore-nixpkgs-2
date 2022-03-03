From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endlessh-go: init at 20220213
Date: Thu, 03 Mar 2022 21:59:41 +0000
Message-ID: <162540.rc819096186@nixpkgs.nixlore.dev>
In-Reply-To: <162540.rc819040494@nixpkgs.nixlore.dev>
References: <162540@nixpkgs.nixlore.dev> <162540.rc819040494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162540#discussion_r819096186
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/endlessh-go/default.nix b/pkgs/servers/endlessh-go/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "shizunge";
> +    repo = "endlessh-go";
> +    rev = version;
> +    sha256 = "sha256-x/38w0GtzYBGWr0ZkfY2HmDEAUI54R833aH0RZSCTC0=";
> +  };
> +  vendorSha256 = "sha256-h/DpbXO+LUsB9NOAXUfNx3VOfEsiolfBEMBrAqVlU3A=";
> +  proxyVendor = true;

This won't build otherwise. If I'm understanding `buildGoModule` correctly, `proxyVendor` should be applied here because there is no other mechanism for dealing with dependencies in the source repo.
