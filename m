From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix nixos test
Date: Sun, 06 Jun 2021 17:27:31 +0000
Message-ID: <125959.rc646162618@nixpkgs.nixlore.dev>
In-Reply-To: <125959@nixpkgs.nixlore.dev>
References: <125959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125959#discussion_r646162618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/graphene.nix b/nixos/tests/installed-tests/graphene.nix
> @@ -2,4 +2,8 @@
>  
>  makeInstalledTest {
>    tested = pkgs.graphene;
> +
> +  testConfig = {
> +    environment.systemPackages = with pkgs; [ gobject-introspection ];

That will not work, you need something like:

```
  postFixup = ''
    wrapProgram "$installedTests/libexec/installed-tests/gjs/minijasmine" \
      --prefix GI_TYPELIB_PATH : "$out/lib/girepository-1.0"
  '';
```
