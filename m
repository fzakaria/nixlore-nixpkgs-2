From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caeml: init at unstable-2023-05-24
Date: Tue, 20 Jun 2023 16:40:24 +0000
Message-ID: <238749.rc1235529102@nixpkgs.nixlore.dev>
In-Reply-To: <238749.patch.d045cfa32ac2@nixpkgs.nixlore.dev>
References: <238749@nixpkgs.nixlore.dev> <238749.patch.d045cfa32ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238749#discussion_r1235529102
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/caeml/default.nix b/pkgs/applications/networking/mailreaders/caeml/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "caeml";
> +  version = "unstable-2023-05-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "ferdinandyb";
> +    repo = pname;

nitpick: 
```suggestion
    repo = finalAttrs.pname;
```
and remove rec
