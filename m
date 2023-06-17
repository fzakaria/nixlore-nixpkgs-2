From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-cli: init at 1.1.19
Date: Sat, 17 Jun 2023 02:39:02 +0000
Message-ID: <238152.rc1232935313@nixpkgs.nixlore.dev>
In-Reply-To: <238152.patch.ac7c37a5d60f@nixpkgs.nixlore.dev>
References: <238152@nixpkgs.nixlore.dev> <238152.patch.ac7c37a5d60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238152#discussion_r1232935313
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/twitch-cli/default.nix b/pkgs/development/tools/twitch-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "twitchdev";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-osR7+oQ0QBIk/OrMb4Txhb31zELi+eoM47GsWgF/PAg=";
> +  };
> +
> +  vendorHash = "sha256-OhcRMXY8s+XciF+gV3cZ8fxtzo9+I76tBPZ0xG8ddHU=";
> +

this fixes `twitch-cli version`

```suggestion

  ldflags = [
    "-s"
    "-w"
    "-X=main.buildVersion=${version}"
  ];

```
