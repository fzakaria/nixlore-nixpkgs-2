From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] confluent-platform: 5.3.0 -> 7.0.1
Date: Sat, 26 Mar 2022 10:33:12 +0000
Message-ID: <165739.rc835748864@nixpkgs.nixlore.dev>
In-Reply-To: <165739.patch.8627cb8b61cd@nixpkgs.nixlore.dev>
References: <165739@nixpkgs.nixlore.dev> <165739.patch.8627cb8b61cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165739#discussion_r835748864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/confluent-platform/default.nix b/pkgs/servers/confluent-platform/default.nix
> @@ -3,34 +3,17 @@
> [...]
> -  };
> -
> -  confluentCli = fetchFromGitHub {
> -    owner = "confluentinc";
> -    repo = "confluent-cli";
> -    rev = "v${version}";
> -    sha256 = "18yvp56b8l074qfkgr4afirgd43g8b023n9ija6dnk6p6dib1f4j";
> +    url = "http://packages.confluent.io/archive/${lib.versions.majorMinor version}/confluent-${version}.tar.gz";

```suggestion
    url = "https://packages.confluent.io/archive/${lib.versions.majorMinor version}/confluent-${version}.tar.gz";
```
