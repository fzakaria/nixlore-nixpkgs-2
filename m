From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aften: apple silicon support
Date: Mon, 09 Aug 2021 04:26:07 +0000
Message-ID: <131666.c894942068@nixpkgs.nixlore.dev>
In-Reply-To: <131666@nixpkgs.nixlore.dev>
References: <131666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131666#issuecomment-894942068
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case, if you click on details, it tells you about the error
here is the trace
```
error: while querying the derivation named 'birdfont-2.29.5':
while evaluating the attribute 'buildInputs' of the derivation 'birdfont-2.29.5' at /nix/store/p2xfgapaaw9q3pjx9racag5naa283q6b-source/pkgs/stdenv/generic/make-derivation.nix:203:11:
while evaluating the attribute 'buildInputs' of the derivation 'webkitgtk-2.32.3' at /nix/store/p2xfgapaaw9q3pjx9racag5naa283q6b-source/pkgs/stdenv/generic/make-derivation.nix:203:11:
while evaluating the attribute 'buildCommand' of the derivation 'webkitgtk_headers' at /nix/store/p2xfgapaaw9q3pjx9racag5naa283q6b-source/pkgs/stdenv/generic/make-derivation.nix:203:11:
while evaluating 'getOutput' at /nix/store/p2xfgapaaw9q3pjx9racag5naa283q6b-source/lib/attrsets.nix:486:23, called from /nix/store/p2xfgapaaw9q3pjx9racag5naa283q6b-source/pkgs/development/libraries/webkitgtk/default.nix:180:25:
attribute 'sdk' missing, at /nix/store/p2xfgapaaw9q3pjx9racag5naa283q6b-source/pkgs/top-level/all-packages.nix:18902:63
```

probably coming from here
```
  webkitgtk = callPackage ../development/libraries/webkitgtk {
    harfbuzz = harfbuzzFull;
    inherit (gst_all_1) gst-plugins-base gst-plugins-bad;
    inherit (darwin.apple_sdk) sdk;
  };
```

you mentioned that there was no sdk for apple_sdk_11 in your other issue I think.
