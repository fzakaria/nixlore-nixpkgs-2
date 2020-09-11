From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 11 Sep 2020 16:20:18 +0000
Message-ID: <93725.c691189660@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-691189660
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things to try in order:

- `systemctl --user restart pipewire`
- Disable unnecessary features:
  ```nix
  self: super: {
    pipewire = super.pipewire.override {
      ofonoSupport = false;
      nativeHspSupport = false;
    };
  }
  ```
- Downgrade PipeWire from 0.3.11:
  ```nix
  self: super: {
    pipewire = super.pipewire.overrideAttrs ({ ... }: rec {
      version = "0.3.9";

      src = super.fetchFromGitLab {
        domain = "gitlab.freedesktop.org";
        owner = "pipewire";
        repo = "pipewire";
        rev = version;
        sha256 = "0q781r32mnm3qy6xcdd2rnb8g50gdi7mi50zmdiq24s24sr8f8r9";
      };
    });
  }
  ```

Please tell me which, if any, of these fixes the problem so that I can try to hunt it down.
