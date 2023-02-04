From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swww: init at 0.7.2
Date: Sat, 04 Feb 2023 17:18:05 +0000
Message-ID: <202280.rc1096562800@nixpkgs.nixlore.dev>
In-Reply-To: <202280.rc1096543842@nixpkgs.nixlore.dev>
References: <202280@nixpkgs.nixlore.dev> <202280.rc1096543842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202280#discussion_r1096562800
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swww/default.nix b/pkgs/tools/wayland/swww/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "Horus645";
> +    repo = pname;
> +    rev = "v0.7.0";
> +    sha256 = "ofJTL+9izMmwENaEVYQ7rjpoEFR1J2szkJxzYb09N7g=";
> +  };
> +  cargoSha256 = "sha256-ntulNQUQZ42CGvwnnQSMQsr/MDSNY/5/Aq2Ew9QItn8=";
> +  buildInputs = [ lz4 libxkbcommon ];
> +  doCheck = false; # Integration tests do not work in sandbox enviroment

It also looks like the tests check for a functioning wayland environment, so probably best to disable them as you did here.

```
thread \'main\' panicked at \'Failed to connect to wayland environment: NoCompositorListening\', daemon/src/wayland.rs:51:45
```
