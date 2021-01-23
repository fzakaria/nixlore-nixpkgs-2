From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: init at 6.9
Date: Sat, 23 Jan 2021 22:23:14 +0000
Message-ID: <104054.rc563206665@nixpkgs.nixlore.dev>
In-Reply-To: <104054.patch.f66f47dd8c5f@nixpkgs.nixlore.dev>
References: <104054@nixpkgs.nixlore.dev> <104054.patch.f66f47dd8c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104054#discussion_r563206665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/getmail6/default.nix b/pkgs/tools/networking/getmail6/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postPatch = ''
> +    # getmail spends a lot of effort to build an absolute path for
> +    # documentation installation; too bad it is counterproductive now
> +    sed -e '/datadir or prefix,/d' -i setup.py
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
