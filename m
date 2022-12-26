From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: init at 1.0.2
Date: Mon, 26 Dec 2022 02:52:01 +0000
Message-ID: <206720.rc1057038018@nixpkgs.nixlore.dev>
In-Reply-To: <206720.patch.2452bd1c491f@nixpkgs.nixlore.dev>
References: <206720@nixpkgs.nixlore.dev> <206720.patch.2452bd1c491f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206720#discussion_r1057038018
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/osv-scanner/default.nix b/pkgs/tools/security/osv-scanner/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-HUgzoQuWBRnt8+lCiu9QfO1XR5EMnqVIkrL+nIMf0IA=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"

may be good to set the over vars too:
```suggestion
    "-X main.version=${version}"
    "-X main.commit=${version}" # this may be better as is: n/a
    "-X main.date=1970-01-01T00:00:00Z"
```
