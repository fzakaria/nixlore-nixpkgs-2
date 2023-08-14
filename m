From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 14 Aug 2023 15:59:12 +0000
Message-ID: <246115.rc1293671511@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.5707d01df2f0@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.5707d01df2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1293671511
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -34,6 +34,8 @@ rec {
>    inherit (import ./formats/java-properties/default.nix { inherit lib pkgs; })
>      javaProperties;
>  
> +  libconfig = (import ./formats/libconfig/default.nix { inherit lib pkgs; }).format;

This could be refactored `import` → `callPackage`, as in the `json` one just under this:
```nix
  #                                 v
  json.generate = name: value: pkgs.callPackage ({ runCommand, jq }: runCommand name {
    nativeBuildInputs = [ jq ];
    value = builtins.toJSON value;
    passAsFile = [ "value" ];
  } ''
    jq . "$valuePath"> $out
  '') {};

```

The only difference is that this is in a different file, which is okay.
