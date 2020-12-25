From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.11.0
Date: Fri, 25 Dec 2020 03:43:53 +0000
Message-ID: <107557.rc548792105@nixpkgs.nixlore.dev>
In-Reply-To: <107557.patch.d7b89aee46b0@nixpkgs.nixlore.dev>
References: <107557@nixpkgs.nixlore.dev> <107557.patch.d7b89aee46b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107557#discussion_r548792105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
> @@ -1,42 +1,53 @@
> [...]
> +  "rdkafka/dynamic_linking"
> +] else [
> +  "leveldb"
> +  "leveldb/leveldb-sys-2"
> +  "jemallocator"
> +  "rdkafka"
> +  "rdkafka/dynamic_linking"
> +]) ++ (lib.optional stdenv.targetPlatform.isUnix "unix")

```suggestion
, features ? ((if !stdenv.isAarch64 then [
  "leveldb"
  "leveldb/leveldb-sys-2"
]) ++ [
  "jemallocator"
  "rdkafka"
  "rdkafka/dynamic_linking"
] ++ (lib.optional stdenv.targetPlatform.isUnix "unix")
```

Did not test.
