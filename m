From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Wed, 05 Mar 2025 09:00:59 +0000
Message-ID: <244934.c2700280338@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2700280338
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheRedHerring95 not sure how @TheRealGramdalf's snippet was working for them, but the snippet below has the current syntax for `pkgs.writeShellApplication`. you'll also want to expand `LD_LIBRARY_PATH` with an empty default in case you don't have it set in your configuration.

```nix
environment.systemPackages = [
  (pkgs.writeShellApplication {
    name = "handbrake";
    text = ''
      LD_LIBRARY_PATH=/run/opengl-driver/lib:${LD_LIBRARY_PATH-} ${lib.getExe pkgs.handbrake} "$@"
    '';
  })
]
```

p.s. if you want the gui you can change `${lib.getExe pkgs.handbrake}` to `${pkgs.handbrake}/bin/ghb`
