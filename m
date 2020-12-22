From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 22:35:07 +0000
Message-ID: <107348.rc547539787@nixpkgs.nixlore.dev>
In-Reply-To: <107348.rc547528254@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.rc547528254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547539787
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    gettext
> +    pkgconfig
> +    check
> +  ];
> +
> +  propagatedBuildInputs = [

I might just misunderstand "propagatedBuildInputs".
But if I just use them as buildInputs, microdnf will complain:

```
-- Checking for module 'libdnf>=0.55.2'
--   Package 'librepo', required by 'libdnf', not found
```
