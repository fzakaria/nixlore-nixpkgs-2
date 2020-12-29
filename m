From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microplane: init at 0.0.25
Date: Tue, 29 Dec 2020 05:35:37 +0000
Message-ID: <107861.rc549574462@nixpkgs.nixlore.dev>
In-Reply-To: <107861.rc549565953@nixpkgs.nixlore.dev>
References: <107861@nixpkgs.nixlore.dev> <107861.rc549565953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107861#discussion_r549574462
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/microplane/default.nix b/pkgs/tools/misc/microplane/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  buildFlagsArray = ''
> +    -ldflags="-s -w -X main.version=v${version}"
> +  '';
> +
> +  postInstall = ''
> +    mv $out/bin/microplane $out/bin/mp

Sounds good to me :+1: 

I was trying to stay close to upstream, and all of their documentation and blog articles I've seen refer to the binary as `mp`, so that's something to take in to account, but I think giving it its full name `microplane` won't be confusing. It will also prevent any unnecessary name conflicts too.
