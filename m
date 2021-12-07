From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soft-serve: init at 0.1.0
Date: Tue, 07 Dec 2021 13:49:48 +0000
Message-ID: <149365.rc764011272@nixpkgs.nixlore.dev>
In-Reply-To: <149365.patch.f81acf898831@nixpkgs.nixlore.dev>
References: <149365@nixpkgs.nixlore.dev> <149365.patch.f81acf898831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149365#discussion_r764011272
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/soft-serve/default.nix b/pkgs/servers/soft-serve/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0z88699q34a9cbhcz12y2qs2qrspfd8yx4ay0r8jzvkgax9ylrlk";
> +  };
> +
> +  vendorSha256 = "1g2iznfh08l23i81x7g2bhc7l8cppshzlyynxik4jshswlpv80sr";
> +
> +  doCheck = false;
> +
> +  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];

```suggestion
  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
  
  nativeBuildInputs = [ makeWrapper ];
  
  postInstall = ''
  	wrapProgram $out/bin/soft \
  		--prefix PATH : "${lib.makeBinPath [ git ]}"
  '';
```
