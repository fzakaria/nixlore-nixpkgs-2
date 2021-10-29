From: "welteki" <welteki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faas-cli: init at 0.13.13
Date: Fri, 29 Oct 2021 08:37:20 +0000
Message-ID: <137102.rc739041577@nixpkgs.nixlore.dev>
In-Reply-To: <137102.rc734065249@nixpkgs.nixlore.dev>
References: <137102@nixpkgs.nixlore.dev> <137102.rc734065249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137102#discussion_r739041577
X-GitHub-Login: welteki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faas-cli/default.nix b/pkgs/development/tools/faas-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  vendorSha256 = null;
> +
> +  subPackages = [ "." ];
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/openfaas/faas-cli/version.GitCommit=${rev}"

For consistency with other binary releases of the cli it is expected that this is set to the actual commit hash of the release and not the default value or tag. Is there a better way to do this than the one I have used here?
