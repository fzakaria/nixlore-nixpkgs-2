From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doggo: init at 0.5.4
Date: Wed, 24 Aug 2022 00:07:00 +0000
Message-ID: <186894.rc953202542@nixpkgs.nixlore.dev>
In-Reply-To: <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
References: <186894@nixpkgs.nixlore.dev> <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186894#discussion_r953202542
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/doggo/default.nix b/pkgs/tools/networking/doggo/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +      vendorSha256 = "sha256-pyzu89HDFrMQqYJZC2vdqzOc6PiAbqhaTgYakmN0qj8=";
> +      nativeBuildInputs = [installShellFiles];
> +      subPackages = ["cmd/doggo"];
> +
> +      ldflags = [
> +        "-w -s"
> +        "-X main.buildVersion=${buildCommit}"

```suggestion
        "-X main.buildVersion=${version}"
```

Upstream [seems to use the version number here](https://github.com/mr-karan/doggo/blob/v0.5.4/.goreleaser.yml#L35) for tagged releases here, so we can probably get away with using `version` here, leaving out `buildCommit` and maybe even dropping build date entirely, since it is largely meaningless?
