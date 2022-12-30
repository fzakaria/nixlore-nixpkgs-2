From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxfer: init at 1.1.7
Date: Fri, 30 Dec 2022 18:34:11 +0000
Message-ID: <208338.rc1059488363@nixpkgs.nixlore.dev>
In-Reply-To: <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
References: <208338@nixpkgs.nixlore.dev> <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208338#discussion_r1059488363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/zxfer/default.nix b/pkgs/applications/system/zxfer/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles makeWrapper ];
> +
> +  installPhase = ''
> +    installManPage zxfer.1m zxfer.8
> +    install -Dm755 ${pname} -t $out/bin/
> +    wrapProgram $out/bin/${pname} --prefix PATH : ${lib.makeBinPath [

```suggestion
    install -Dm755 zxfer -t $out/bin/
    wrapProgram $out/bin/zxfer --prefix PATH : ${lib.makeBinPath [
```
