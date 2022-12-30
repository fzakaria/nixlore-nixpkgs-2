From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.12.1 -> 1.13.1
Date: Fri, 30 Dec 2022 17:26:16 +0000
Message-ID: <207845.c1368022816@nixpkgs.nixlore.dev>
In-Reply-To: <207845@nixpkgs.nixlore.dev>
References: <207845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207845#issuecomment-1368022816
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the package. If somebody in the future comes across this, with a bit of luck this might be a workaround:

```nix
{
  environment.systemPackages = [
    # ...
  ] ++ (with import (fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "refs/tags/22.11";
    hash = "sha256-/HEZNyGbnQecrgJnfE8d0WC5c1xuPSD2LUpB6YXlg4c=";
  }) { }; [
    obs-studio
    obs-studio-plugins.obs-backgroundremoval
  ]);
}
```
