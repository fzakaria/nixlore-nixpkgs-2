From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: fix indexing statuses in elasticsearch
Date: Thu, 07 Apr 2022 10:04:47 +0000
Message-ID: <167655.rc844955320@nixpkgs.nixlore.dev>
In-Reply-To: <167655.patch.6e629bf17fbe@nixpkgs.nixlore.dev>
References: <167655@nixpkgs.nixlore.dev> <167655.patch.6e629bf17fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167655#discussion_r844955320
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -21,6 +22,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Ngfs15YKLfSBOKju3BzpZFnenB370jId2G1g9Qy1y5w=";
>    };
>  
> +  patches = [
> +    # Fix indexing statuses in ElasticSearch
> +    (fetchpatch {
> +      url = "https://github.com/mastodon/mastodon/pull/17912.patch";

That PR got merged. Could you pull in https://github.com/mastodon/mastodon/commit/ef196c913c77338be5ebb1e02af2f6225f857080 please?
