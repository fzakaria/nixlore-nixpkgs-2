From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-acro: init at 0.10.1
Date: Sun, 06 Mar 2022 13:04:38 +0000
Message-ID: <161512.rc820231736@nixpkgs.nixlore.dev>
In-Reply-To: <161512.patch.f27d4c8790e1@nixpkgs.nixlore.dev>
References: <161512@nixpkgs.nixlore.dev> <161512.patch.f27d4c8790e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161512#discussion_r820231736
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-acro/default.nix b/pkgs/tools/misc/pandoc-acro/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "0.10.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-JMfSQXX+BCGdFQYPFB+r08WRnhT3aXfnBNINROxCUA0=";
> +  };
> +in
> +buildPythonApplication rec {

```suggestion
buildPythonApplication {
```

If I'm reading it right, you don't need `rec`, because you're already using an explicit `let`.
