From: "zanculmarktum" <zanculmarktum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: use the absolute path of libXcursor.so.1
Date: Mon, 19 Oct 2020 13:42:11 +0000
Message-ID: <101064.c712165083@nixpkgs.nixlore.dev>
In-Reply-To: <101064@nixpkgs.nixlore.dev>
References: <101064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101064#issuecomment-712165083
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further test shows that my overlays work because I used the following:

```nix
final: prev:
{
  xorg = prev.xorg // {
    libX11 = prev.xorg.libX11.overrideAttrs (oldAttrs: {
      postPatch = (oldAttrs.postPatch or "") + ''
        substituteInPlace src/CrGlCur.c --replace "libXcursor.so.1" "${final.xorg.libXcursor}/lib/libXcursor.so.1"
      '';
    });
  };
}
```

instead of:

```nix
final: prev:
{
  xorg = prev.xorg.overrideScope' (self: super: {
    libX11 = super.libX11.overrideAttrs (oldAttrs: {
      postPatch = (oldAttrs.postPatch or "") + ''
        substituteInPlace src/CrGlCur.c --replace "libXcursor.so.1" "${self.libXcursor}/lib/libXcursor.so.1"
      '';
    });
  });
}
```

The latter gave me infinite recursion.
