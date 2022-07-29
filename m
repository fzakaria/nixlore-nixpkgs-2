From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Fri, 29 Jul 2022 00:50:50 +0000
Message-ID: <179489.rc932781161@nixpkgs.nixlore.dev>
In-Reply-To: <179489.rc923676731@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.rc923676731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r932781161
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
> [...]
> +```nix
> +fetchurl {
> +  url = "http://www.example.org/hello-1.1.tar.gz";
> +  sha256 = "";
> +};
> +```
> +
> +Hash mismatches generate an error message containing the correct sha256.

```suggestion
Use the resulting error message to determine the correct hash.

<error message here>
```
[NixOS Wiki as an old article on this](https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs) (also [this one](https://nixos.wiki/wiki/How_to_fetch_Nixpkgs_with_an_empty_NIX_PATH)), and this is probably where most people learn the `nix-prefetch-url` trick. Not sure if we should include it here as well, as it is obviously less convenient than just taking the result of the error message.
