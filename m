From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Fri, 09 Jul 2021 13:08:28 +0000
Message-ID: <129710.rc666935782@nixpkgs.nixlore.dev>
In-Reply-To: <129710.rc666857856@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.rc666857856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r666935782
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -21,20 +43,30 @@ mkDerivation rec {
> [...]
> +      usrsctp
> +    ]
> +    ++ lib.optionals voiceMessagesSupport [
> +      gst_all_1.gst-plugins-base
> +      gst_all_1.gst-plugins-good
> +    ]
> +    ++ lib.optional (chatType == "webkit") qtwebkit
> +    ++ lib.optional (chatType == "webengine") qtwebengine;

I would decline this one. In current form it’s being patch-friendly. Any new entry is added independently.

If you take this one even with indentation:
``` nix
buildInputs = [
  # ...
] ++ lib.optional (chatType == "webkit") qtwebkit
  ++ lib.optional (chatType == "webengine") qtwebengine;
```

Imagine adding another list:

``` nix
buildInputs = [
  # ...
] ++ lib.optional (chatType == "webkit") qtwebkit
  ++ lib.optional (chatType == "webengine") qtwebengine
  ++ lib.optionals foo [
  # ...
];
```

This would look just weird. But with original style it looks more or less okay:

``` nix
buildInputs =
  [
    # ...
  ] 
  ++ lib.optional (chatType == "webkit") qtwebkit
  ++ lib.optional (chatType == "webengine") qtwebengine
  ++ lib.optionals foo [
    # ...
  ];
```
