From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojq: init at 0.12.7
Date: Tue, 01 Mar 2022 04:08:03 +0000
Message-ID: <162301.rc816434038@nixpkgs.nixlore.dev>
In-Reply-To: <162301.patch.94adf26120fe@nixpkgs.nixlore.dev>
References: <162301@nixpkgs.nixlore.dev> <162301.patch.94adf26120fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162301#discussion_r816434038
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gojq/default.nix b/pkgs/development/tools/gojq/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  vendorSha256 = "sha256-1wN1nMpvkkrKISuI9tCxX8nL73TQr9snHS9A1UWCArQ=";
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  passthru.tests.version = testVersion {
> +    package = self;

```suggestion
    package = gojq;
```
You can instead add gojq as an argument to the derivation, even if it looks a bit weird - equally as the let in hackery...
