From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnuradio 3.8 installation not detecting other installed gr-packages
Date: Fri, 24 Sep 2021 18:14:15 +0000
Message-ID: <139334.c926829685@nixpkgs.nixlore.dev>
In-Reply-To: <139334@nixpkgs.nixlore.dev>
References: <139334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139334#issuecomment-926829685
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I think this is by design and that the way to install gnuradio with extra blocks is to use something like this:

```
  environment.systemPackages = with pkgs; [
    (gnuradio.override {
      extraPackages = with gnuradio.pkgs; [
        # ais is broken for GR3.9
        #ais
      ];
    })
  ];
```

(From my /etc/nixos/configuration.nix.)

That being said, I also have this snippet in my config:

```
  # Uncomment to compose environments imperatively with nix-env
  #environment.profileRelativeEnvVars = {
  #  GRC_BLOCKS_PATH = [ "/share/gnuradio/grc/blocks" ];
  #};
```

It's been years since I used gnuradio, other people might have better/more input.
