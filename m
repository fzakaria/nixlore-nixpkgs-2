From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: supersonic
Date: Tue, 04 Apr 2023 19:06:18 +0000
Message-ID: <224658.c1496462771@nixpkgs.nixlore.dev>
In-Reply-To: <224658@nixpkgs.nixlore.dev>
References: <224658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224658#issuecomment-1496462771
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a working expression if you would like to PR it over:

```nix
{ lib
, buildGoModule
, fetchFromGitHub
, pkg-config
, xorg
, mpv
, libGL
}:

buildGoModule rec {
  pname = "supersonic";
  version = "unstable-2023-04-02";

  src = fetchFromGitHub {
    owner = "dweymouth";
    repo = pname;
    rev = "7164fa15c66407592a4f4fc07ec699df4f4c52d2";
    hash = "sha256-/1g1bvL7OSMwAD6vTShtOacRMOaVUZfgbqFyQpPoajc=";
  };

  vendorHash = "sha256-Fy1JvZ6fdkTyeQPNN8KrndJolpJMpZ0w5C3VYzQ40K8=";

  ldflags = [ "-s" "-w" ];

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    mpv
    libGL
  ] ++ (with xorg; [
    libX11
    libXcursor
    libXrandr
    libXinerama
    libXi
    libXxf86vm
  ]);

  meta = with lib; {
    description = "A lightweight cross-platform desktop client for Subsonic music servers";
    homepage = "https://github.com/dweymouth/supersonic";
    changelog = "https://github.com/dweymouth/supersonic/blob/${src.rev}/CHANGELOG.md";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ ];
  };
}
```

Remember to also add yourself as a maintainer as I did not want to maintain this since I don't use Subsonic.
