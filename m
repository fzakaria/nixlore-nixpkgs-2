From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] src-cli: init at 4.5.0
Date: Wed, 14 Dec 2022 06:53:34 +0000
Message-ID: <205931.rc1048078721@nixpkgs.nixlore.dev>
In-Reply-To: <205931.patch.530e9ee1e918@nixpkgs.nixlore.dev>
References: <205931@nixpkgs.nixlore.dev> <205931.patch.530e9ee1e918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205931#discussion_r1048078721
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/src-cli/default.nix b/pkgs/development/tools/misc/src-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorSha256 = "sha256-18i/jdESkbvYHGwiKVpLMP5tnfBgiYV+sspk1iUGjOo=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Command line interface to Sourcegraph";
> +    homepage = "https://github.com/sourcegraph/src-cli";

Add the changelog to meta will allow tools (e.g., `nix-update`) to add the changelog entry to the commit.

```suggestion
    homepage = "https://github.com/sourcegraph/src-cli";
    changelog = "https://github.com/sourcegraph/src-cli/blob/${version}/CHANGELOG.md";
```
