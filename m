From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timidity: add enableVorbis option
Date: Thu, 24 Oct 2024 09:44:56 +0000
Message-ID: <201828.rc1814652770@nixpkgs.nixlore.dev>
In-Reply-To: <201828.patch.bb9c433426fa@nixpkgs.nixlore.dev>
References: <201828@nixpkgs.nixlore.dev> <201828.patch.bb9c433426fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201828#discussion_r1814652770
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1041,6 +1041,7 @@ in {
>    tika = runTest ./tika.nix;
>    timescaledb = handleTest ./timescaledb.nix {};
>    timezone = handleTest ./timezone.nix {};
> +  timidity = handleTest ./timidity {};

```suggestion
  timidity = handleTestOn ["aarch64-linux" "x86_64-linux"] ./timidity {};
```

Maybe `handleTestOn` to restrict to the systems where the test actually works?
