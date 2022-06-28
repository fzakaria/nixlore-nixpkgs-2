From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add changelogger package
Date: Tue, 28 Jun 2022 18:27:50 +0000
Message-ID: <179450.rc908812443@nixpkgs.nixlore.dev>
In-Reply-To: <179450.patch.b607d51a88ef@nixpkgs.nixlore.dev>
References: <179450@nixpkgs.nixlore.dev> <179450.patch.b607d51a88ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179450#discussion_r908812443
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/changelogger/default.nix b/pkgs/tools/misc/changelogger/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  vendorSha256 = "sha256-RmLSuLZdYpA557xN7fkPZm5ektxvRHil1E2u1qR7EO0=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/MarkusFreitag/changelogger/cmd.BuildVersion=${version}"
> +    "-X github.com/MarkusFreitag/changelogger/cmd.BuildDate=${buildDate}"

Please specify the date here. It should be `1970-01-01T00:00:00` because the upstream uses gorelaser which follows this template.
```suggestion
    "-X github.com/MarkusFreitag/changelogger/cmd.BuildDate=1970-01-01T00:00:00"
```
