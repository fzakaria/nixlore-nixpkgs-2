From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
Date: Mon, 04 Jul 2022 17:20:52 +0000
Message-ID: <175212.c1174019632@nixpkgs.nixlore.dev>
In-Reply-To: <175212@nixpkgs.nixlore.dev>
References: <175212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1174019632
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR is open and welcomes your review: https://github.com/NixOS/nixpkgs/pull/180145

In the meanwhile, this works for me on Dell XPS 13 9310.

```nix
{
  services.fprintd = let
    libfprint-tod = pkgs.libfprint.overrideAttrs (_: rec {
      pname = "libfprint-tod";
      version = "1.94.3+tod1";
      src = pkgs.fetchFromGitLab {
       domain = "gitlab.freedesktop.org";
       owner = "3v1n0";
       repo = "libfprint";
       rev = "v${version}";
       sha256 = "sha256-rtkZ1q5A8MxaDjrdVCqLUUuA6v1ob07v95/U9wV+ydk=";
     };
    });
  in {
    enable = true;
    package = pkgs.fprintd.override { libfprint = libfprint-tod; };
    tod = {
      enable = true;
      driver = pkgs.libfprint-2-tod1-goodix.override { libfprint-tod = libfprint-tod; };
    };
  };
  systemd.services."fprintd".environment."G_MESSAGES_DEBUG" = "all"; # for good measure
}
```
