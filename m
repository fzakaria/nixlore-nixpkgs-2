From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Sun, 31 Oct 2021 22:47:41 +0000
Message-ID: <103940.rc739887215@nixpkgs.nixlore.dev>
In-Reply-To: <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r739887215
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  buildCommand = ''
> +    mkdir -p $out/share/netcoredbg
> +    cp ${unmanaged}/* $out/share/netcoredbg
> +    cp ${managed}/lib/netcoredbg/* $out/share/netcoredbg
> +    makeWrapper $out/share/netcoredbg/netcoredbg $out/bin/netcoredbg
> +  '';
> +
> +  meta = {


```suggestion
  meta = with lib; {
    description = "Managed code debugger with MI interface for CoreCLR";
    homepage = "https://github.com/Samsung/netcoredbg";
    license = licenses.mit;
    platforms = platforms.unix;
    maintainers = [ maintainers.leo60228 ];
  };
```
