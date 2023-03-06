From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 06 Mar 2023 23:47:10 +0000
Message-ID: <216245.c1457227035@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1457227035
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan  Ok here's the two most minimal configs that can work for me.  One with the commit you made to howdy and one without.

The minimal config without your addition to howdy
```nix
{
  services.howdy.enable = true;

  services.howdy.settings = {
    video = {
      timeout = 4;
      device_path = "/dev/video2";
      dark_threshold = 60;
      recording_plugin = "opencv";
    };

    debug = {
      end_report = false;
    };
  };
}
```

And the minimal config with your change to howdy

```nix
{
  services.howdy.enable = true;
  nixpkgs.overlays = [
    (final: prev: {
      howdy = prev.howdy.overrideAttrs (old: {
        src = prev.fetchFromGitHub {
          owner = "fufexan";
          repo = "howdy";
          rev = "dceebf0f194e55429baaf9696ed5ae38ab9ddf92";
          hash = "sha256-6C8AqB83pJ5LMq+0JdsrMfkGNxxn1uv8jfoCe8BAGeY=";
        };
      });
    })
  ];

  services.howdy.settings = {
    video = {
      device_path = "/dev/video2";
    };
  };
}
```

Seems it doesn't like the config when the `video` section is undefined and when the `device_path` isn't defined.  Is this something I'll just need to have in the my config? It might not make sense to default to `/dev/video2`.
