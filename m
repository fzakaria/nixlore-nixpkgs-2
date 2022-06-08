From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Wed, 08 Jun 2022 20:20:28 +0000
Message-ID: <176950.rc892826531@nixpkgs.nixlore.dev>
In-Reply-To: <176950.patch.2b5981c5c79b@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.patch.2b5981c5c79b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r892826531
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,32 +1,57 @@
> [...]
> +        cat > netrc <<EOF
> +        machine ${domain}
> +                login ''$${varBase}USERNAME
> +                password ''$${varBase}PASSWORD
> +        EOF
> +      '' else ''
> +        touch netrc
> +        curlOpts="$curlOpts --header PRIVATE-TOKEN:''$${varBase}PASSWORD"

In principle, there should be a space between the header name and argument, but this would require curlOpts to be an array as in #164662.

```suggestion
        curlOptsList+=("--header" "PRIVATE-TOKEN: ''$${varBase}PASSWORD")
```
