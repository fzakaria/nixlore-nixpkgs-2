From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.python-keycloak: 0.27.0 -> 2.6.0
Date: Wed, 26 Oct 2022 12:25:18 +0000
Message-ID: <197892.r1156402835@nixpkgs.nixlore.dev>
In-Reply-To: <197892@nixpkgs.nixlore.dev>
References: <197892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197892#pullrequestreview-1156402835
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update doesn't seem to [set the version](https://github.com/marcospereirampj/python-keycloak/blob/master/pyproject.toml#L3) in the GitHub releases.

Requires something like

```nix
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace 'version = "0.0.0"' 'version = "${version}"'
  '';
```
