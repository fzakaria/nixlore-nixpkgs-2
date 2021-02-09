From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigpio: init at 79
Date: Tue, 09 Feb 2021 00:20:44 +0000
Message-ID: <98052.rc572470461@nixpkgs.nixlore.dev>
In-Reply-To: <98052.patch.bd4b3619d874@nixpkgs.nixlore.dev>
References: <98052@nixpkgs.nixlore.dev> <98052.patch.bd4b3619d874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98052#discussion_r572470461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pigpio/default.nix b/pkgs/applications/misc/pigpio/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace '$(DESTDIR)/opt/pigpio/cgi' '$(DESTDIR)/$(prefix)/cgi'
> +    substituteInPlace Makefile --replace 'ldconfig' '# ldconfig'
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

stdenv.lib got recently deprecated.
