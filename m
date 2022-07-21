From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss-mdns: 0.10.0 -> 0.15.1
Date: Thu, 21 Jul 2022 00:52:19 +0000
Message-ID: <182236.rc926160969@nixpkgs.nixlore.dev>
In-Reply-To: <182236.patch.cec55883678b@nixpkgs.nixlore.dev>
References: <182236@nixpkgs.nixlore.dev> <182236.patch.cec55883678b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182236#discussion_r926160969
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nss-mdns/default.nix b/pkgs/tools/networking/nss-mdns/default.nix
> @@ -1,14 +1,17 @@
> [...]
> -  src = fetchurl {
> -    url = "http://0pointer.de/lennart/projects/nss-mdns/nss-mdns-${version}.tar.gz";
> -    sha256 = "0vgs6j0qsl0mwzh5a0m0bykr7x6bx79vnbyn0r3q289rghp3qs0y";
> +  src = fetchFromGitHub {
> +    owner = "lathiat";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-iRaf9/gu9VkGi1VbGpxvC5q+0M8ivezCz/oAKEg5V1M=";

```suggestion
    hash = "sha256-iRaf9/gu9VkGi1VbGpxvC5q+0M8ivezCz/oAKEg5V1M=";
```

Nixpkgs is slowly moving to SRI hashes, thus the `hash` attribute now.
