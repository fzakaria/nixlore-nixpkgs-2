From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify cannot start in Wayland mode
Date: Thu, 02 Sep 2021 00:24:22 +0000
Message-ID: <136362.c910944260@nixpkgs.nixlore.dev>
In-Reply-To: <136362@nixpkgs.nixlore.dev>
References: <136362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136362#issuecomment-910944260
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can gather, [this is often the result as of now](https://community.spotify.com/t5/Desktop-Linux/Wayland-support/m-p/5232627/highlight/true#M20557).

I get the same result:

```
/nix/store/g6ckv8vqb8zh395zaapr19dsdilvd37m-spotify-1.1.55.498.gf9a83c60/bin/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/g6ckv8vqb8zh395zaapr19dsdilvd37m-spotify-1.1.55.498.gf9a83c60/bin/.spotify-wrapped)
/nix/store/p6b9qzkp4inda1cqihsh7jpw5ybjlngl-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/p6b9qzkp4inda1cqihsh7jpw5ybjlngl-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped)
/nix/store/p6b9qzkp4inda1cqihsh7jpw5ybjlngl-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/p6b9qzkp4inda1cqihsh7jpw5ybjlngl-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped)
/proc/self/exe: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
[1]    208446 segmentation fault (core dumped)  spotify --enable-features=UseOzonePlatform --ozone-platform=wayland
```

Something might need to be done by the Spotify devs to properly support Wayland, as using the Ozone Wayland platform is an experimental sort of workaround that doesn't always work out perfectly if the original developers have not added proper support.
