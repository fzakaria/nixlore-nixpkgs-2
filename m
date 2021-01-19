From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 19 Jan 2021 01:24:34 +0000
Message-ID: <104003.rc559859864@nixpkgs.nixlore.dev>
In-Reply-To: <104003.patch.d458869fc1e3@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.patch.d458869fc1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r559859864
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    packageOverrides = self: super: {
> +      django = super.django_3;
> +    };
> +  };
> +in
> +  with py.pkgs;
> +
> +buildPythonPackage  rec {

if this is just needed for the command, please use `buildPythonApplication`
```suggestion
buildPythonApplication  rec {
```
This will also avoid the need to wrap it later
