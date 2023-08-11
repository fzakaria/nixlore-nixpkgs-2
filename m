From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substitute-all.nix: Define in terms of the `substitute` bash function
Date: Fri, 11 Aug 2023 19:00:27 +0000
Message-ID: <238636.rc1291688978@nixpkgs.nixlore.dev>
In-Reply-To: <238636.patch.dae4ee5555c1@nixpkgs.nixlore.dev>
References: <238636@nixpkgs.nixlore.dev> <238636.patch.dae4ee5555c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238636#discussion_r1291688978
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
> @@ -1,12 +1,52 @@
> [...]
> +, passthru ? { }
> +, meta ? { }
> +# The remaining arguments are the variables to replace.
> +, ...
> +}@args:
> +
> +let
> +  variables = builtins.removeAttrs args [

`removeAttrs` is still kinda terrible.
It'd be nicer to first have a function that does the right thing for all possible key value combinations, and then define `substituteAll` in terms of that function for compatibility.

The interface could be something like this when called

```nix
substituteStrings {
  nativeBuildInputs = [ foolint ];
  checkPhase = ''
    runHook preCheck;
    barlint $out;
    runHook postCheck;
  '';
  replacements = {
    "@foo@" = lib.getExe foo;
  };
};
```

(note that I'm also making the `@`s explicit for better grepping)
