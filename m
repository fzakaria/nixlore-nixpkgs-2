From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Wed, 28 Apr 2021 09:03:34 +0000
Message-ID: <120084.c828286091@nixpkgs.nixlore.dev>
In-Reply-To: <120084@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#issuecomment-828286091
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried adding patches as @SuperSandro2000 suggested, however the build fails to use `cargoSha256` and complains about it being outdated. I can't get it to give me a "newer" one. I'm posting the derivation I got so far. If anyone could help me I'd be grateful.
```nix
{ lib
, stdenv
, pkg-config
, rustPlatform
, fetchFromGitHub
, fetchpatch
, makeWrapper
, glib
, gst_all_1
, CoreServices
, IOKit
, Security
}:

rustPlatform.buildRustPackage rec {
  pname = "hunter";
  version = "2020-05-25-unstable";

  src = fetchFromGitHub {
    owner = "rabite0";
    repo = "hunter";
    rev = "355d9a3101f6d8dc375807de79e368602f1cb87d";
    sha256 = "sha256-R2wNkG8bFP7X2pdlebHK6GD15qmD/zD3L0MwVthvzzQ=";
  };

  patches = [
    (fetchpatch {
      name = "remove-dependencies-on-rust-nightly";
      url =
        "https://github.com/06kellyjac/hunter/commit/a5943578e1ee679c8bc51b0e686c6dddcf74da2a.diff";
      sha256 = "sha256-eOwBFfW5m8tPnu+whWY/53X9CaqiVj2WRr25G+Yy7qE=";
    })
    (fetchpatch {
      name = "fix-accessing-core-when-moved-with-another-clone";
      url =
        "https://github.com/06kellyjac/hunter/commit/2e95cc567c751263f8c318399f3c5bb01d36962a.diff";
      sha256 = "sha256-yTzIXUw5qEaR2QZHwydg0abyZVXfK6fhJLVHBI7EAro=";
    })
    (fetchpatch {
      name = "chore-cargo-update";
      url =
        "https://github.com/06kellyjac/hunter/commit/b0be49a82191a4420b6900737901a71140433efd.diff";
      sha256 = "sha256-ctxoDwyIJgEhMbMUfrjCTy2SeMUQqMi971szrqEOJeg=";
    })
    (fetchpatch {
      name = "chore-cargo-upgrade-+-cargo-update";
      url =
        "https://github.com/06kellyjac/hunter/commit/1b8de9248312878358afaf1dac569ebbccc4321a.diff";
      sha256 = "sha256-+4DZ8SaKwKNmr2SEgJJ7KZBIctnYFMQFKgG+yCkbUv0=";
    })
    (fetchpatch {
      name = "fix-resolve-breaking-changes-from-package-updates";
      url =
        "https://github.com/06kellyjac/hunter/commit/2484f0db580bed1972fd5000e1e949a4082d2f01.diff";
      sha256 = "sha256-K+WUxEr1eE68XejStj/JwQpMHlhkiOw6PmiSr1GO0kc=";
    })
  ];

  RUSTC_BOOTSTRAP = 1;

  nativeBuildInputs = [ makeWrapper pkg-config ];
  buildInputs = [
    glib
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-plugins-bad
  ] ++ lib.optionals stdenv.isDarwin [ CoreServices IOKit Security ];

  cargoBuildFlags = [ "--no-default-features" "--features=img,video" ];

  postInstall = ''
    wrapProgram $out/bin/hunter --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
  '';

  cargoSha256 = "sha256-+1M22yQ8g9pKDYf5Zm9ae6oawoKB7kqFjykKbDeGDg8=";

  meta = with lib; {
    description = "The fastest file manager in the galaxy!";
    homepage = "https://github.com/rabite0/hunter";
    license = licenses.wtfpl;
    maintainers = with maintainers; [ fufexan ];
  };
}
```
EDIT: solved with @OPNA2608's help again.
