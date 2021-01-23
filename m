From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 13:42:57 +0000
Message-ID: <109393.rc563154209@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc562534222@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc562534222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563154209
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  # this intentionally reproduces the same directory structure as it
> +  # is in the upstream repo, but only copies the files that are
> +  # needed.
> +  buildCommand = ''
> +    mkdir -p $out/lib/systemd/system
> +    mkdir -p $out/packaging/nix
> +    sed -e 's|ExecStart=.*||' \

@deviant thank you very much for the detailed description! now i know what i should do and why.

i'm still struggling though:

```
  patches = [
    (substituteAll {
      src = ./bee-clef.patch;
      clef = "${go-ethereum}/bin/clef";
      # this fails, but i also need to somehow inject paths that are referring to files in $out 
      #??? inherit out;
    })
  ];
```

this makes the patch apply (and indeed fail loudly when it doesn't apply).

in the patch i do this: 
```
@clef@ ... --rules @out@/packaging/rules.js ...
```

but i get this (notice that $out got replaced to the **patch file**, not the bee-clef package's output):

```
/nix/store/ahqyg0cybhiv15jgh37ydi7yv1md79hw-go-ethereum-1.9.24/bin/clef ... --rules /nix/store/2w3qj5dw172vbjbq66gv2wx0rvkqknyr-bee-clef.patch/packaging/rules.js ...
```
