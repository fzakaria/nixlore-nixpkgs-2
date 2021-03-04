From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 19:26:19 +0000
Message-ID: <115016.rc587756373@nixpkgs.nixlore.dev>
In-Reply-To: <115016.rc586826352@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev> <115016.rc586826352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#discussion_r587756373
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -860,7 +868,7 @@
>      "tradfri" = ps: with ps; [ ]; # missing inputs: pytradfri[async]
>      "trafikverket_train" = ps: with ps; [ pytrafikverket ];
>      "trafikverket_weatherstation" = ps: with ps; [ pytrafikverket ];
> -    "transmission" = ps: with ps; [ transmissionrpc ];
> +    "transmission" = ps: with ps; [ ]; # missing inputs: transmissionrpc

I tried exactly that yesterday,

```diff
diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
index eeb117a984e..18577e68f36 100755
--- a/pkgs/servers/home-assistant/parse-requirements.py
+++ b/pkgs/servers/home-assistant/parse-requirements.py
@@ -42,6 +42,7 @@ PKG_PREFERENCES = {
     "tensorflow-bin_2": "tensorflow",
     "tensorflowWithoutCuda": "tensorflow",
     "tensorflow-build_2": "tensorflow",
+    "transmissionrpc": "transmission-rpc",
     "whois": "python-whois",
 }
```

but that went nowhere.

What Mic asks is for us to reintroduce the 0.11 version, a partial revert of #112237.
