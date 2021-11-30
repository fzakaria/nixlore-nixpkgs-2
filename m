From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helvum build fails with multiple pkg-config's errors
Date: Tue, 30 Nov 2021 15:18:42 +0000
Message-ID: <148012.c982735122@nixpkgs.nixlore.dev>
In-Reply-To: <148012@nixpkgs.nixlore.dev>
References: <148012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148012#issuecomment-982735122
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, removing `gtk4` from `buildInputs` removes most paths from `PKG_CONFIG_PATH` (PCP) except:
```
/nix/store/kvrjf555a1jlkmsblrnfvlm64s23kyx7-glib-2.70.1-dev/lib/pkgconfig
/nix/store/y8lcgc3jid5bzdny7sik64xli8nvz3ib-zlib-1.2.11-dev/lib/pkgconfig
/nix/store/ppcwqk94q07k51ygwlwzxci6pzl1hi07-libffi-3.4.2-dev/lib/pkgconfig
/nix/store/2pjnp0sc0f905bbgikqbmcagal8nm6kb-pipewire-0.3.40-dev/lib/pkgconfig
```

ok, something goes wrong, so that the path for gtk+3 is added to PCP instead of gtk4.
