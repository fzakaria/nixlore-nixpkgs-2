From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apache-airflow: 2.5.0 -> 2.5.1
Date: Thu, 11 May 2023 07:31:29 +0000
Message-ID: <214565.c1543480325@nixpkgs.nixlore.dev>
In-Reply-To: <214565@nixpkgs.nixlore.dev>
References: <214565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214565#issuecomment-1543480325
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the airflow package should be moved out of the python package set. All packages that require it as a library can then live inside its own python package set instead.

The idea for home-assistant was this:

```patch
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index c31862f59d1a..13fc0d523855 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -300,6 +300,7 @@ let
       # internal python packages only consumed by home-assistant itself
       home-assistant-frontend = self.callPackage ./frontend.nix { };
       home-assistant-intents = self.callPackage ./intents.nix { };
+      homeassistant = super.toPythonPackage home-assistant { };
     })
   ];
