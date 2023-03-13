From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-go: init at 1.5.2
Date: Mon, 13 Mar 2023 21:54:52 +0000
Message-ID: <221073.rc1134655194@nixpkgs.nixlore.dev>
In-Reply-To: <221073.patch.8d32fec9ccac@nixpkgs.nixlore.dev>
References: <221073@nixpkgs.nixlore.dev> <221073.patch.8d32fec9ccac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221073#discussion_r1134655194
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/speedtest-go/default.nix b/pkgs/tools/networking/speedtest-go/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  subPackages = [ "speedtest.go" ];
> +
> +  # test suite requires network
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "CLI and Go API to Test Internet Speed using speedtest.net";
> +    homepage = "https://github.com/showwin/speedtest-go";

Tools (e.g., `nix-update`) can pick this up and add a link to the changelog to the commit message and/or the Pr description.

```suggestion
    homepage = "https://github.com/showwin/speedtest-go";
    changelog = "https://github.com/showwin/speedtest-go/releases/tag/v${version}";
```
