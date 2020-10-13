From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rep: init at 0.2.1
Date: Tue, 13 Oct 2020 22:44:48 +0000
Message-ID: <100448.rc504300543@nixpkgs.nixlore.dev>
In-Reply-To: <100448.patch.2c9ffab4e283@nixpkgs.nixlore.dev>
References: <100448@nixpkgs.nixlore.dev> <100448.patch.2c9ffab4e283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100448#discussion_r504300543
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rep/default.nix b/pkgs/development/tools/rep/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace rc/rep.kak --replace '$(rep' '$('"$out/bin/rep"
> +  '';
> +  makeFlags = [ "prefix=${placeholder "out"}" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Single-shot nREPL client";
> +    homepage = https://github.com/eraserhd/rep;

```suggestion
    homepage = "https://github.com/eraserhd/rep";
```
