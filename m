From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxysql: init at 2.3.2
Date: Sat, 06 Nov 2021 14:46:09 +0000
Message-ID: <141656.rc744132655@nixpkgs.nixlore.dev>
In-Reply-To: <141656.patch.028d78ea58c4@nixpkgs.nixlore.dev>
References: <141656@nixpkgs.nixlore.dev> <141656.patch.028d78ea58c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141656#discussion_r744132655
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/proxysql/default.nix b/pkgs/servers/sql/proxysql/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    sed -i s_/usr/bin/proxysql_$out/bin/proxysql_ $out/lib/systemd/system/*.service
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://proxysql.com/";

I was checking this out locally and curious if it would Just Work(tm) on my mac, but, no luck there. We can save some cycles by skipping the build attempts and maybe someone with some more time could fix the build issues.
```suggestion
    homepage = "https://proxysql.com/";
    broken = stdenv.isDarwin;
```
