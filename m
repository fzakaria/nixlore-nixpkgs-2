From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Fri, 01 Apr 2022 19:40:52 +0000
Message-ID: <166537.rc840872163@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc840724192@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc840724192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840872163
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -1,17 +1,62 @@
> [...]
>  
>    graalvm11-ce = mkGraal rec {
> -    version = "22.0.0.2";
> +    config = {
> +      x86_64-darwin = {
> +        arch = "darwin-amd64";
> +        products = commonProducts ++ [ "python-installable-svm" ];
> +        version = graalvm11-ce-release-version;

I was thinking more of something like this. On `mkGraal.nix`, you can add one more parameter:

```nix
{ javaVersion
, platforms
, config
, defaultVersion
, useMusl ? false
}:
```

Then you could do something like this:

```nix
graalvm17-ce = mkGraal rec {
  defaultVersion = "22.0.0.2";
  config = {
    aarch64-darwin = {
      arch = "darwin-aarch64";
      products = [
        "graalvm-ce"
        "native-image-installable-svm"
      ];
      version = "22.2.0-dev-20220331_1955";
    };
  };
};
```

This way there is no repetition, and it is very clear what is happening IMO.
