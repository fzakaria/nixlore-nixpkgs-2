From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross compiling extensions
Date: Wed, 30 Nov 2022 01:09:46 +0000
Message-ID: <202041.rc1035433368@nixpkgs.nixlore.dev>
In-Reply-To: <202041.patch.f5b543245026@nixpkgs.nixlore.dev>
References: <202041@nixpkgs.nixlore.dev> <202041.patch.f5b543245026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202041#discussion_r1035433368
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -187,6 +187,11 @@ let
>                sed -i '/CC_VERSION_MESSAGE/d' $rbConfig
>              ''
>            }
> +
> +          # Allow to override compiler. This is important for cross compiling as
> +          # we need to set a compiler that is different from the build one.
> +          sed -i 's/CONFIG\["CC"\] = "\(.*\)"/CONFIG["CC"] = ENV["CC"] || "\1"/'  "$rbConfig"


```suggestion
  awk -i inplace -F' = ' \
    ' # operate on the line starting with
      /^  CONFIG\["CC"\]/ {
        # replace the right hand side
        sub($2, "ENV[\"CC\"] || \"1\"")
      }; { print }' "$rbConfig"
  # test that the line isn't mangled in case upstream made the above unnecessary
  grep -qx '  CONFIG\["CC"\] = ENV\["CC"\] || "1"' "$rbConfig"
```
