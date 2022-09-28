From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomodoro: init at 0.1.0
Date: Wed, 28 Sep 2022 22:16:31 +0000
Message-ID: <182212.rc982905448@nixpkgs.nixlore.dev>
In-Reply-To: <182212.patch.37b39a41a58b@nixpkgs.nixlore.dev>
References: <182212@nixpkgs.nixlore.dev> <182212.patch.37b39a41a58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182212#discussion_r982905448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "sha256-6ZhWStZebXSwrej36DXifrsrmR1SWW3PwGUX0hqPwE4=";
> +  buildInputs = lib.optionals stdenv.isDarwin [ Foundation ];
> +
> +  meta = with lib; {
> +    description = "A simple CLI pomodoro timer using desktop notifications written in Rust";
> +    homepage = "https://github.com/SanderJSA/Pomodoro";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ annaaurora ];

```suggestion
    maintainers = with maintainers; [ annaaurora ];
    # error: redefinition of module 'ObjectiveC'
    broken = stdenv.isDarwin;
```
