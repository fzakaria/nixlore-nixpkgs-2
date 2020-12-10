From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: init at 0.2.0
Date: Thu, 10 Dec 2020 22:54:11 +0000
Message-ID: <106546.rc540557226@nixpkgs.nixlore.dev>
In-Reply-To: <106546.rc540447152@nixpkgs.nixlore.dev>
References: <106546@nixpkgs.nixlore.dev> <106546.rc540447152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106546#discussion_r540557226
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nerdctl/default.nix b/pkgs/applications/networking/cluster/nerdctl/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorSha256 = "0scywhllxk1m6456wggdmn7sgvy5x3gz2xnyfq9jnvvzap8byr2v";
> +
> +  buildFlagsArray = [
> +    "-ldflags="
> +    "-w"
> +    "-s"
> +    "-X github.com/AkihiroSuda/nerdctl/pkg/version.Version=v${version}"
> +    "-X github.com/AkihiroSuda/nerdctl/pkg/version.Revision=${commitSha}"

Yes, that's correct. Currently there isn't an easy way to get the git hash without setting it manually which then gets overlooked.
