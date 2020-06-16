From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elinks: bump to newest version, thereby making it usable again
Date: Tue, 16 Jun 2020 11:17:32 +0000
Message-ID: <90593.rc440774080@nixpkgs.nixlore.dev>
In-Reply-To: <90593.patch.71cfbba07243@nixpkgs.nixlore.dev>
References: <90593@nixpkgs.nixlore.dev> <90593.patch.71cfbba07243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90593#discussion_r440774080
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/elinks/default.nix b/pkgs/applications/networking/browsers/elinks/default.nix
> @@ -36,18 +36,24 @@ stdenv.mkDerivation {
> [...]
>      ;
> +  
> +  preConfigure = ''
> +    patchShebangs ./autogen.sh
> +    ./autogen.sh
> +  '';
>  
>    meta = {

Currently ofborg fails to evaluate this, as `maintainers` isn't in scope.
```suggestion
  meta = with stdenv.lib; {
    description = "Full-featured text-mode web browser (package based on the fork felinks)";
    homepage = "https://github.com/rkd77/felinks";
    license = licenses.gpl2;
    platforms = platforms.linux;
    maintainers = with maintainers; [ iblech ];
  };
```
