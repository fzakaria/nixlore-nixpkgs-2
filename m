From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: set version to a valid datetime string
Date: Tue, 11 May 2021 06:44:47 +0000
Message-ID: <121786.rc629888536@nixpkgs.nixlore.dev>
In-Reply-To: <121786.rc629738366@nixpkgs.nixlore.dev>
References: <121786@nixpkgs.nixlore.dev> <121786.rc629738366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121786#discussion_r629888536
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -18,7 +23,7 @@ buildGoModule rec {
>    subPackages = [ "." ];
>  
>    patchPhase = ''
> -    sed -i "s/Version.*/Version = \"${version}\"/g" cmd/build-constants.go
> +    sed -i "s/Version.*/Version = \"${versionTimestamp}\"/g" cmd/build-constants.go

That wouldn't change the version, wouldn't it? `"2021-04-22T15-44-28Z"` -> replace `: / -` -> still `"2021-04-22T15-44-28Z"` which would be rejected by the minio browser.
