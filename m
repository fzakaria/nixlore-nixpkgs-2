From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad.libraries.packages3d: reduce size to allow caching
Date: Mon, 21 Aug 2023 06:15:48 +0000
Message-ID: <248517.rc1299653481@nixpkgs.nixlore.dev>
In-Reply-To: <248517.patch.a98aced3f5fb@nixpkgs.nixlore.dev>
References: <248517@nixpkgs.nixlore.dev> <248517.patch.a98aced3f5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248517#discussion_r1299653481
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stepreduce/default.nix b/pkgs/applications/misc/stepreduce/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "sethhillbrand";
> +    repo = "stepreduce";
> +    rev = "e89091c33b67e2a18584e1fe3560bfd48ae98773";
> +    hash = "sha256-bCseBQ6J3sWFt0kzaRkV11lwzOGvNPebvQ6w4OJaMBs=";
> +  };
> +
> +  installPhase = "install -Dm755 stepreduce $out/bin/stepreduce";

Please include pre/post hooks:

```
  installPhase = ''
    runHook preInstall

    install -Dm755 stepreduce $out/bin/stepreduce

    runHook postInstall
  '';
```
