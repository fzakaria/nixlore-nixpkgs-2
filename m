From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: init at 1.2
Date: Wed, 09 Aug 2023 16:17:58 +0000
Message-ID: <248147.r1569989955@nixpkgs.nixlore.dev>
In-Reply-To: <248147@nixpkgs.nixlore.dev>
References: <248147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248147#pullrequestreview-1569989955
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Additionally, please switch to the `finalAttrs` pattern if `buildPythonApplication` supports it (not tested): https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes

What it more or less boils down to:
```nix
python3.pkgs.buildPythonApplication rec {
  version = "1.2";

  src = fetchFromGitHub {
    rev = "refs/tags/${version}";
  };

  meta = with lib; {
    changelog = "https://github.com/anufrievroman/waypaper/releases/tag/${version}";
  };
}
```
becomes
```nix
python3.pkgs.buildPythonApplication (finalAttrs: {
  version = "1.2";

  src = fetchFromGitHub {
    rev = "refs/tags/${finalAttrs.version}";
  };

  meta = with lib; {
    changelog = "https://github.com/anufrievroman/waypaper/releases/tag/${finalAttrs.version}";
  };
})
```
