From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Tue, 17 Oct 2023 11:06:06 +0000
Message-ID: <243288.rc1361930454@nixpkgs.nixlore.dev>
In-Reply-To: <243288.patch.8873c496a20a@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev> <243288.patch.8873c496a20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#discussion_r1361930454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -37,48 +33,36 @@ let
> [...]
>  
> -  src = fetchurl {
> -    hash = "sha256-IONnsSDbnX2qz+Xya0taHYSViTOiRI36AfcxmY3dNpo=";
> -    url = "mirror://apache/pulsar/pulsar-${version}/apache-pulsar-${version}-src.tar.gz";
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "pulsar-client-cpp";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "v${version}";
```
that won't work unless hash is overwritten which easily hides bugs
