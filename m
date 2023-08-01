From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: init at 1.12.2
Date: Tue, 01 Aug 2023 15:56:52 +0000
Message-ID: <241997.rc1280848882@nixpkgs.nixlore.dev>
In-Reply-To: <241997.patch.59e85cb8abd3@nixpkgs.nixlore.dev>
References: <241997@nixpkgs.nixlore.dev> <241997.patch.59e85cb8abd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241997#discussion_r1280848882
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/fastfetch \
> +      --prefix LD_LIBRARY_PATH : "${finalAttrs.ldLibraryPath}"
> +    wrapProgram $out/bin/flashfetch \
> +      --prefix LD_LIBRARY_PATH : "${finalAttrs.ldLibraryPath}"
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta =  {
```
