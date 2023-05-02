From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshocker: init at 0.3.2
Date: Tue, 02 May 2023 18:22:55 +0000
Message-ID: <229104.rc1182897975@nixpkgs.nixlore.dev>
In-Reply-To: <229104.rc1181268418@nixpkgs.nixlore.dev>
References: <229104@nixpkgs.nixlore.dev> <229104.rc1181268418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229104#discussion_r1182897975
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sshocker/default.nix b/pkgs/tools/security/sshocker/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-WcPKMF8KNx7zlsdTnFf8vnW/uZZL1F4JWqMK7+qmyCk=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/lima-vm/sshocker/pkg/version.Version=${version}"

It's not necessary to make the package work, but it is relying on an (IMO) unintuitive behavior of nix, that converts `[ "foo" "bar baz" ]` into `foo bar baz` instead of `foo 'bar baz'`. There is a nixpkgs-hammering [lint](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/no-flags-spaces.md) that suggests something similar for `*Flags`. Using `=` here looks a little better than splitting into two elements (`"-X" "github.com...=${version}"`), so that's what I opted for, but feel free to do that instead.
