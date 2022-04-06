From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request for dxhd (sxhkd but Golang)
Date: Wed, 06 Apr 2022 09:05:19 +0000
Message-ID: <167470.c1090032593@nixpkgs.nixlore.dev>
In-Reply-To: <167470@nixpkgs.nixlore.dev>
References: <167470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167470#issuecomment-1090032593
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rakinishraq thanks for showing interest

This package isn't packaged for any other normal [repos](https://repology.org/project/dxhd/versions) and it hasn't been updated for a couple of months, and the last tag being "18 Jun 2021" and the last GH release being "05 Apr 2021"

I'd say this is one more suited to a personal [NUR](https://github.com/nix-community/nur) as it seems very nichec 
But if you were going to maintain it I guess you could add it to the main nixpkgs

Another option is grabbing the release off GH since it is static it'd probably work on NixOS
Or use go to install it via `go get`/`go install`

---

```nix
{ lib, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
  pname = "dxhd";
  version = "unstable-2021-11-11";

  src = fetchFromGitHub {
    owner = "dakyskye";
    repo = pname;
    rev = "e47570232b2d2a5bd90e7fdeab104443f3fd4048";
    sha256 = "sha256-k0yybeAKKy2670iq4nFl1QJCYnXmyFQGcSCx3AlZniM=";
  };
  vendorSha256 = "sha256-yL18s5n5PMo/oqjJ8jT6k/dm3AB9kIGX8Oa+TU06cI0=";

  ldflags = [ "-s" "-w" ];

  meta = with lib; {
    homepage = "https://github.com/dakyskye/dxhd/tree/master";
    description = "daky's X11 Hotkey Daemon";
    license = licenses.mit;
    platforms = platforms.linux;
    # maintainers = with maintainers; [ ];
  };
}
```
