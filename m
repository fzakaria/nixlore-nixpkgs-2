From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/docker: pass tlsVerify to support http registries
Date: Tue, 01 Jun 2021 12:29:57 +0000
Message-ID: <125211.rc643057001@nixpkgs.nixlore.dev>
In-Reply-To: <125211.patch.ab4649e9d11f@nixpkgs.nixlore.dev>
References: <125211@nixpkgs.nixlore.dev> <125211.patch.ab4649e9d11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125211#discussion_r643057001
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -105,7 +107,13 @@ rec {
>        sourceURL = "docker://${imageName}@${imageDigest}";
>        destNameTag = "${finalImageName}:${finalImageTag}";
>      } ''
> -      skopeo --insecure-policy --tmpdir=$TMPDIR --override-os ${os} --override-arch ${arch} copy "$sourceURL" "docker-archive://$out:$destNameTag"
> +      skopeo \
> +        --src-tls-verify=${if tlsVerify then "true" else "false"} \

```suggestion
        --src-tls-verify=${lib.boolToString tlsVerify} \
```

fwiw
