From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomodoro: init at 0.1.0
Date: Thu, 22 Sep 2022 09:10:48 +0000
Message-ID: <182212.rc977403283@nixpkgs.nixlore.dev>
In-Reply-To: <182212.patch.37b39a41a58b@nixpkgs.nixlore.dev>
References: <182212@nixpkgs.nixlore.dev> <182212.patch.37b39a41a58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182212#discussion_r977403283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.1.0";
> +in rustPlatform.buildRustPackage {
> +  inherit pname;
> +  inherit version;
> +  src = fetchFromGitHub {
> +    # Anna Aurora forked SanderJSA's repo to add git version tags. SanderJSA didn't respond when Anna Aurora requested dem to add git version tags.
> +    owner = "auroraanna";
> +    repo = pname;

```suggestion
    owner = "SanderJSA";
    repo = "Pomodoro";
```
Using a fork just for a git tag is not worth it since we might miss updates from the upstream repo if it is not updated.
