From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radicale DecSync
Date: Fri, 22 Aug 2025 16:45:14 +0000
Message-ID: <124881.c3214988147@nixpkgs.nixlore.dev>
In-Reply-To: <124881@nixpkgs.nixlore.dev>
References: <124881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124881#issuecomment-3214988147
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@waltmck 

> Is anybody still using this almost three years later? As far as I can tell there is still no good alternative to DecSync for peer-to-peer contacts and calendar syncing.

i do as i also haven't found any other P2P alternative. today i updated my expressions and found this to work:

```nix
  radicale-decsync = pkgs.radicale.overrideAttrs (old: {
    propagatedBuildInputs = old.propagatedBuildInputs ++ [ radicale-storage-decsync ];
    makeWrapperArgs = "--prefix LD_LIBRARY_PATH ':' ${lib.makeLibraryPath [ pkgs.libxcrypt-legacy ]}";
  });
```
