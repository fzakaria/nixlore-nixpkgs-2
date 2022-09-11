From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zbctl: init at 8.0.6
Date: Sun, 11 Sep 2022 00:15:40 +0000
Message-ID: <190114.rc967718486@nixpkgs.nixlore.dev>
In-Reply-To: <190114.patch.de5fe798a8c5@nixpkgs.nixlore.dev>
References: <190114@nixpkgs.nixlore.dev> <190114.patch.de5fe798a8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190114#discussion_r967718486
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/zbctl/default.nix b/pkgs/tools/admin/zbctl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = if stdenv.hostPlatform.system == "x86_64-darwin" then fetchurl {
> +    url = "https://github.com/camunda/zeebe/releases/download/${version}/zbctl.darwin";
> +    sha256 = "17hfjrcr6lmw91jq24nbw5yz61x6larmx39lyfj6pwlz0710y13p";
> +  } else fetchurl {
> +    url = "https://github.com/camunda/zeebe/releases/download/${version}/zbctl";
> +    sha256 = "1xng11x7wcjvc0vipdrqyn97aa4jlgcp7g9aw4d36fw0xp9p47kp";
> +  };


```suggestion
  } else if stdenv.hostPlatform.system == "x86_64-linux" fetchurl {
    url = "https://github.com/camunda/zeebe/releases/download/${version}/zbctl";
    sha256 = "1xng11x7wcjvc0vipdrqyn97aa4jlgcp7g9aw4d36fw0xp9p47kp";
  } else throw "Unsupported platform";
```
