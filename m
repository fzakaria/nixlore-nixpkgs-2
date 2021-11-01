From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Mon, 01 Nov 2021 23:16:39 +0000
Message-ID: <103940.rc740618569@nixpkgs.nixlore.dev>
In-Reply-To: <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r740618569
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Managed code debugger with MI interface for CoreCLR";
> +    homepage = "https://github.com/Samsung/netcoredbg";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    maintainers = [ lib.maintainers.leo60228 ];

As we used `with lib;` before, it's already in scope:
```suggestion
    license = licenses.mit;
    platforms = platforms.unix;
    maintainers = [ maintainers.leo60228 ];
```
