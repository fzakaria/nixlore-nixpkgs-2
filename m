From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.19
Date: Mon, 22 Nov 2021 15:44:28 +0000
Message-ID: <143475.rc754402597@nixpkgs.nixlore.dev>
In-Reply-To: <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
References: <143475@nixpkgs.nixlore.dev> <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143475#discussion_r754402597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "equinix-labs";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-jQKoj55ty68yMDOa7/ulH1xZdI1GUoFyiPWdBHRWDNM=";
> +  };
> +  checkInputs = [ getent ];
> +  vendorSha256 = "sha256-IJ2Gq5z1oNvcpWPh+BMs46VZMN1lHyE+M7kUinTSRr8=";
> +  preCheck = ''

```suggestion
buildGoModule rec {
  pname = "otel-cli";
  version = "0.0.19";

  src = fetchFromGitHub {
    owner = "equinix-labs";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-jQKoj55ty68yMDOa7/ulH1xZdI1GUoFyiPWdBHRWDNM=";
  };

  checkInputs = [ getent ];

  vendorSha256 = "sha256-IJ2Gq5z1oNvcpWPh+BMs46VZMN1lHyE+M7kUinTSRr8=";

  preCheck = ''
```
