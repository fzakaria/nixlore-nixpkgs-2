From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nlohmann_json: 3.9.1 -> 3.10.2 and make checkPhase work
Date: Tue, 14 Sep 2021 15:27:30 +0000
Message-ID: <137019.rc708387912@nixpkgs.nixlore.dev>
In-Reply-To: <137019.patch.1172c99c506e@nixpkgs.nixlore.dev>
References: <137019@nixpkgs.nixlore.dev> <137019.patch.1172c99c506e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137019#discussion_r708387912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlohmann_json/default.nix b/pkgs/development/libraries/nlohmann_json/default.nix
> @@ -1,41 +1,46 @@
> [...]
> -
>    nativeBuildInputs = [ cmake ];
>  
>    cmakeFlags = [
>      "-DBuildTests=${if doCheck then "ON" else "OFF"}"
>      "-DJSON_MultipleHeaders=ON"
> -  ];
> +  ] ++ lib.lists.optional doCheck "-DJSON_TestDataDirectory=${testData}";

```suggestion
  ] ++ lib.optional doCheck "-DJSON_TestDataDirectory=${testData}";
```
