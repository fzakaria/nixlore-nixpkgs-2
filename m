From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv2: 1.18.2 -> 1.18.10
Date: Mon, 13 Mar 2023 22:44:36 +0000
Message-ID: <220902.rc1134690567@nixpkgs.nixlore.dev>
In-Reply-To: <220902.rc1134675878@nixpkgs.nixlore.dev>
References: <220902@nixpkgs.nixlore.dev> <220902.rc1134675878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220902#discussion_r1134690567
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -1,45 +1,73 @@
> [...]
> -    sha256 = "sha256-TokfvHRMBYVb6136gugisUkX3Wbpj4K4Iw29HHqy4F4=";
> +    url = "https://lv2plug.in/spec/${pname}-${version}.tar.xz";
> +    hash = "sha256-eMUbzyG1Tli7Yymsy7Ta4Dsu15tSD5oB5zS9neUwlT8=";
>    };
>  
>    nativeBuildInputs = [
> +    asciidoc
> +    codespell

AFAIU it's pulled in by default when tests are ran: https://gitlab.com/lv2/lv2/-/blob/master/test/meson.build#L9. What would be the better option? Patch the test out, disable tests? At a glance the dependency does not look large.
