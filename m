From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Fri, 10 Sep 2021 17:03:41 +0000
Message-ID: <119110.rc706337909@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r706337909
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/build-client.nix b/pkgs/servers/peertube/build-client.nix
> @@ -24,20 +24,20 @@ rec {
>      inherit version;
>      pname = "peertube-client";
>      src = sources;
> +
> +    nativeBuildInputs = [ nodejs esbuild ];

```suggestion
    nativeBuildInputs = [ nodejs ];
```
I think you should either change this to `esbuild_locked` or remove it completely. As `esbuild_locked` is explicitly referenced in `buildPhase` this should work without it.
