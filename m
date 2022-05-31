From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 31 May 2022 02:01:44 +0000
Message-ID: <137003.rc885146804@nixpkgs.nixlore.dev>
In-Reply-To: <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r885146804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jigasi/default.nix b/pkgs/servers/jigasi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  arch = "amd64";
> +  src = fetchurl {
> +    url = "https://download.jitsi.org/stable/${pname}_${version}-1_${arch}.deb";
> +    sha256 = "0riij1i3k33rgzs4gqjffvcrx18a1dmz825nzk85xpsh972z0a4n";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;

```suggestion
stdenv.mkDerivation rec {
  pname = "jigasi";
  version = "1.1-231-gd792d0f";
  
  src = fetchurl {
    url = "https://download.jitsi.org/stable/${pname}_${version}-1_amd64.deb";
    sha256 = "0riij1i3k33rgzs4gqjffvcrx18a1dmz825nzk85xpsh972z0a4n";
  };
```
or can we easily build from source?
