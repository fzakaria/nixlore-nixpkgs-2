From: "AaronVerDow" <AaronVerDow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add package for camset (v4l2-ctl GUI)
Date: Sun, 09 Feb 2025 22:00:08 +0000
Message-ID: <205100.c2646619273@nixpkgs.nixlore.dev>
In-Reply-To: <205100@nixpkgs.nixlore.dev>
References: <205100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205100#issuecomment-2646619273
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've written this as a package:

```
{
  python312Packages,
  fetchFromGitHub,
  gobject-introspection,
  v4l-utils,
  wrapGAppsHook3
}:

python312Packages.buildPythonPackage rec {
  name = "camset";
  src = fetchFromGitHub {
    owner = "azeam";
    repo = "camset";
    rev = "b813ba9b1d29f2d46fad268df67bf3615a324f3e";
    hash = "sha256-vTF3MJQi9fZZDlbEj5800H22GGWOte3+KZCpSnsSTaQ=";
  };

  nativeBuildInputs = [
    gobject-introspection
    wrapGAppsHook3
  ];

  propagatedBuildInputs = [ 
    python312Packages.pygobject3
    python312Packages.opencv4
    v4l-utils
  ];

  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';
}
```

I'm not sure about a submission though; there have been no updates in a few years and there are no release versions in the repo.
