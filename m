From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 31 Jan 2023 17:17:28 +0000
Message-ID: <175000.rc1092251157@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1092251157
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "opensearch";
> +  version = "2.3.0";
> +
> +  src = fetchurl {
> +    url = "https://artifacts.opensearch.org/releases/bundle/opensearch/2.3.0/opensearch-2.3.0-linux-x64.tar.gz";

```suggestion
  version = "2.3.0";

  src = fetchurl {
    url = "https://artifacts.opensearch.org/releases/bundle/opensearch/${version}/opensearch-${version}-linux-x64.tar.gz";
```

Tie the source URL to the version, so we don't have to modify it on every update. That being said, the latest release seems to be 2.5.0.

And what about other targets than x86_64-linux, are there any?
