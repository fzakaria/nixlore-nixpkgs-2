From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: enable macOS build and add features
Date: Sun, 20 Sep 2020 08:13:53 +0000
Message-ID: <97661.rc491666850@nixpkgs.nixlore.dev>
In-Reply-To: <97661.rc491572799@nixpkgs.nixlore.dev>
References: <97661@nixpkgs.nixlore.dev> <97661.rc491572799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97661#discussion_r491666850
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade/default.nix b/pkgs/development/libraries/opencascade/default.nix
> @@ -33,6 +44,10 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/tpaviot/oce/commit/3b44656e93270d782009b06ec4be84d2a13f8126.patch";
>        sha256 = "1ccakkcwy5g0184m23x0mnh22i0lk45xm8kgiv5z3pl7nh35dh8k";
>      })
> +    (fetchpatch {
> +      url = "https://github.com/tpaviot/oce/commit/cf50d078cd5fac03a48fd204938bd240930a08dc.patch";
> +      sha256 = "1szrh4ai9dfkwhk425glyz4brrfhw1vg06jcsnmq18fgmih6x6kj";

Ok, interesting. I ran

```
hannesweisbach@MBP nixpkgs % nix-prefetch-url --type sha256 http://github.com/tpaviot/oce/commit/cf50d078cd5fac03a48fd204938bd240930a08dc.patch
[0.0 MiB DL]
path is '/nix/store/cdqknhxvd9p2g0yzm6kdxpr9s3k90syl-cf50d078cd5fac03a48fd204938bd240930a08dc.patch'
1szrh4ai9dfkwhk425glyz4brrfhw1vg06jcsnmq18fgmih6x6kj
```

Is this incorrect?

**Edit:**

Shouldtn't be the store paths
```/nix/store/an2f9fnbn5p0yzr0yxja57jgs8kjhzqa-cf50d078cd5fac03a48fd204938bd240930a08dc.patch```

and

```/nix/store/cdqknhxvd9p2g0yzm6kdxpr9s3k90syl-cf50d078cd5fac03a48fd204938bd240930a08dc.patch```

be the same?
