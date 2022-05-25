From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watson: patch fixing shell completion
Date: Wed, 25 May 2022 17:57:46 +0000
Message-ID: <174315.rc881961769@nixpkgs.nixlore.dev>
In-Reply-To: <174315.rc881012417@nixpkgs.nixlore.dev>
References: <174315@nixpkgs.nixlore.dev> <174315.rc881012417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174315#discussion_r881961769
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/watson/default.nix b/pkgs/applications/office/watson/default.nix
> @@ -13,6 +13,10 @@ buildPythonApplication rec {
>      sha256 = "sha256-/AASYeMkt18KPJljAjNPRYOpg/T5xuM10LJq4LrFD0g=";
>    };
>  
> +  patches = [
> +    ./fix-completions.patch # https://github.com/TailorDev/Watson/pull/473

```suggestion
    # https://github.com/TailorDev/Watson/pull/473
    (fetchpatch {
      name = "fix-completion.patch";
      url = "https://github.com/TailorDev/Watson/commit/8ee6ef0f307fce6a8a93018652449604cd9937cf.patch";
      sha256 = "sha256-/vqY4eMzvealw2BdoG5jGzLMNGqZ3Oq5K+uGTH0Fyaw=";
    })
```

And include `fetchpatch` above.
