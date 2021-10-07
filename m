From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godns: init at 2.5
Date: Thu, 07 Oct 2021 04:08:53 +0000
Message-ID: <140827.rc723834451@nixpkgs.nixlore.dev>
In-Reply-To: <140827.patch.bd47be3c8653@nixpkgs.nixlore.dev>
References: <140827@nixpkgs.nixlore.dev> <140827.patch.bd47be3c8653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140827#discussion_r723834451
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/godns/default.nix b/pkgs/tools/networking/godns/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoModule rec {
> +  pname = "godns";
> +  version = "2.5";
> +  src = fetchgit {
> +    url = "https://github.com/TimothyYe/godns";
> +    rev = "v${version}";
> +    sha256 = "sha256-ia0FmV2KlFPh9gmKOqVxiStgmBbX9vUIc7KllpUt44Q=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "TimothyYe";
    repo = "godns";
    rev = "v${version}";
    sha256 = "<replace later on>";
  };
```
And add fetchFromGitHub to the arguments of the derivation. `fetchFromGithub` is preferred because it's a lot faster by downloading a tarball instead of a complete git repo.
