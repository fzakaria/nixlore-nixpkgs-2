From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Fri, 18 Aug 2023 01:34:10 +0000
Message-ID: <231366.rc1297898083@nixpkgs.nixlore.dev>
In-Reply-To: <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1297898083
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, system ? builtins.currentSystem
> +}:
> +let
> +  binary-download-details = {
> +    x86_64-linux = {
> +      filename = "packager-linux-x64";
> +      sha256 = "13f8n83sphk6frwcbkk8xd7yalfsqaclcw3jl6jzkg1dy7l1g0rj";
> +    };

```suggestion
    "x86_64-linux" = {
      filename = "packager-linux-x64";
      hash = "sha256-MoMX6PEtvPmloXJwRpnC2lHlT+tozsV4dmbCqweyyI0=";
    };
```

Run `nix hash to-sri sha256:13f8n83sphk6frwcbkk8xd7yalfsqaclcw3jl6jzkg1dy7l1g0rj` to modify to SRI hash.
