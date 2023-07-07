From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oddjob: init at 0.34.7
Date: Fri, 07 Jul 2023 20:57:27 +0000
Message-ID: <241974.rc1256466291@nixpkgs.nixlore.dev>
In-Reply-To: <241974.patch.6bc52c386fe9@nixpkgs.nixlore.dev>
References: <241974@nixpkgs.nixlore.dev> <241974.patch.6bc52c386fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241974#discussion_r1256466291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/oddjob/default.nix b/pkgs/os-specific/linux/oddjob/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  postConfigure = ''
> +    substituteInPlace src/oddjobd.c --replace "globals.selinux_enabled" "FALSE"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Odd Job Daemon";
> +    homepage = "https://pagure.io/oddjob";
> +    changelog = "https://pagure.io/oddjob/blob/c539e931b6dac3f1dd51cd54696adf918fad0053/f/ChangeLog";

```suggestion
    changelog = "https://pagure.io/oddjob/blob/oddjob-${version}/f/ChangeLog";
```
