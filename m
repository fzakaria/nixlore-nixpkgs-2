From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Thu, 03 Dec 2020 11:26:35 +0000
Message-ID: <105674.c737882082@nixpkgs.nixlore.dev>
In-Reply-To: <105674@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#issuecomment-737882082
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a cursory look, it seems that other packages are building electron apps with something like this:

```nix
nativeBuildInputs = [ makeWrapper ];
postInstall = ''
  makeWrapper '${electron}/bin/electron' "$out/bin/application-name" \
    --add-flags "$out/share/path-to-application"
'';
```

Here's a full example:  [element-desktop](https://github.com/NixOS/nixpkgs/blob/d06276eb8d5b0b484d4070b6dd5d49e4f6fe74c3/pkgs/applications/networking/instant-messengers/element/element-desktop.nix)

Could you try building from source using a similar approach? Building from source would be beneficial because it would make this package available for platforms other than `x86_64-linux`.
