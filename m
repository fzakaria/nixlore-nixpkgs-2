From: "avanc" <avanc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip broken with strict version check
Date: Wed, 30 Nov 2022 14:28:54 +0000
Message-ID: <198059.c1332233581@nixpkgs.nixlore.dev>
In-Reply-To: <198059@nixpkgs.nixlore.dev>
References: <198059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198059#issuecomment-1332233581
X-GitHub-Login: avanc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a workaround until the pull request is merged?
As buildPythonApplication somehow depends on pip, I have the same problem with my derivation:
```
{ lib, python3Packages }:
with python3Packages;
buildPythonApplication {
  pname = "mqtt-tools-timestamp";
  version = "0.1";

  propagatedBuildInputs = [ asyncio-mqtt ];

  src = ./.;
}
```

nix-shell returns the same error regarding pip.
