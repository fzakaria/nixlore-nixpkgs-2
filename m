From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: new rule for voyager keyboard
Date: Sun, 26 Nov 2023 18:32:38 +0000
Message-ID: <258292.rc1405456992@nixpkgs.nixlore.dev>
In-Reply-To: <258292.patch.9d5d8af186d1@nixpkgs.nixlore.dev>
References: <258292@nixpkgs.nixlore.dev> <258292.patch.9d5d8af186d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258292#discussion_r1405456992
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zsa-udev-rules/default.nix b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
> @@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
>    dontConfigure = true;
>    dontBuild = true;
>    dontFixup = true;
> +  patches = [
> +    ./voyager.patch

Sorry for not being clear on communication about my idea, i meant something like this

```suggestion
    # https://github.com/zsa/wally/pull/135
    (fetchpatch {
      url =
        "https://github.com/zsa/wally/commit/bceec979b283123da45502e236cf24afad753f2b.patch";
      sha256 = "sha256-ZkzKffTobhJEKPsvLwZT0QzlvCU5BOh0/9HBFQvH+KM=";
    })
```

As we have already a downloadable patch from Github, we can and should use that instead of duplicating the code here.
Instead of the commit we could also use the PR changes, but that would break if upstream requests changes.
