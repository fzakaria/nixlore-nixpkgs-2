From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally-models: init
Date: Sun, 27 Aug 2023 20:34:53 +0000
Message-ID: <251119.rc1306719374@nixpkgs.nixlore.dev>
In-Reply-To: <251119@nixpkgs.nixlore.dev>
References: <251119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251119#discussion_r1306719374
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/bergamot-models/default.nix b/pkgs/misc/bergamot-models/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +        homepage = "https://browser.mt/";
> +        # https://github.com/browsermt/students/blob/master/LICENSE.md
> +        license = lib.licenses.cc-by-sa-40;
> +      };
> +    };
> +
> +in lib.listToAttrs (map (withCodeAsKey mkModelPackage) modelSpecs) // {
> +  passthru.updateScript = ./update.sh;

(I'm not sure whether this is the right way to set an update script for a whole
package set, or whether this is possible at all).
