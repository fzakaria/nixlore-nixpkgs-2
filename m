From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojq: init at 0.12.7
Date: Wed, 02 Mar 2022 15:00:22 +0000
Message-ID: <162301.rc817776570@nixpkgs.nixlore.dev>
In-Reply-To: <162301.rc817738891@nixpkgs.nixlore.dev>
References: <162301@nixpkgs.nixlore.dev> <162301.rc817738891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162301#discussion_r817776570
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gojq/default.nix b/pkgs/development/tools/gojq/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-hdrxd1eyr5y2G1LsQgmih7H6I3Dsbo0qmXr2WhpeghQ=";
> +  };
> +
> +  vendorSha256 = "sha256-1wN1nMpvkkrKISuI9tCxX8nL73TQr9snHS9A1UWCArQ=";
> +
> +  CGO_ENABLED = 0;

We typically leave `CGO_ENABLED` unless disabling it fixes a build or to match an upstream release.

It's easy enough for someone to `.overrideAttrs(_: { CGO_ENABLED = 0; })` if they really need a CGO disabled build

---

Also I built gojq with `CGO_ENABLED` unset and forced to `1` and both times I got a static binary

```
λ ldd ./result/bin/gojq
$	not a dynamic executable
```

so it looks like it doesn't depend on anything that uses CGO anyway so `CGO_ENABLED = 0;` does nothing
