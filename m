From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk: add 16.0.0
Date: Fri, 19 Mar 2021 01:06:45 +0000
Message-ID: <116781.rc597340963@nixpkgs.nixlore.dev>
In-Reply-To: <116781.rc597284378@nixpkgs.nixlore.dev>
References: <116781@nixpkgs.nixlore.dev> <116781.rc597284378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116781#discussion_r597340963
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/sources.json b/pkgs/development/compilers/adoptopenjdk-bin/sources.json
> @@ -146,27 +146,27 @@
>        "jdk": {
>          "hotspot": {
>            "aarch64": {
> -            "build": "8",
> +            "build": "8.1",

@SuperSandro2000 that's what AdoptOpenJDK API responds with:

```
$ curl -s https://api.adoptopenjdk.net/v2/latestAssets/releases/openjdk13 | jq 'map(select(.os == "linux" and .architecture == "aarch64" and .binary_type == "jdk"))[0]'
{
  "os": "linux",
  "architecture": "aarch64",
  "binary_type": "jdk",
  "openjdk_impl": "hotspot",
  "binary_name": "OpenJDK13U-jdk_aarch64_linux_hotspot_13.0.2_8.tar.gz",
  "binary_link": "https://github.com/AdoptOpenJDK/openjdk13-binaries/releases/download/jdk-13.0.2%2B8/OpenJDK13U-jdk_aarch64_linux_hotspot_13.0.2_8.tar.gz",
  "binary_size": 206018212,
  "checksum_link": "https://github.com/AdoptOpenJDK/openjdk13-binaries/releases/download/jdk-13.0.2%2B8/OpenJDK13U-jdk_aarch64_linux_hotspot_13.0.2_8.tar.gz.sha256.txt",
  "version": "13",
  "version_data": {
    "openjdk_version": "13.0.2+8",
    "semver": "13.0.2+8.1"
  },
  "heap_size": "normal",
  "download_count": 3076,
  "updated_at": "2020-01-21T09:21:39Z",
  "timestamp": "2020-01-21T09:21:39Z",
  "release_name": "jdk-13.0.2+8",
  "release_link": "https://github.com/AdoptOpenJDK/openjdk13-binaries/releases/tag/jdk-13.0.2%2B8"
}
```

see `semver` in `version_data`: that's what is being used [in `generate-sources.py`](https://github.com/NixOS/nixpkgs/blob/3ee1fb4f09/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py#L37) (I just run `generate-sources.py` to update `sources.json` for the reference, didn't edit it manually)

If I were to guess, maybe something changed in AdoptOpenJDK's build process for those versions, but the underlying source and expected output is the same?
