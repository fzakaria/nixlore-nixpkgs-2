From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Tue, 01 Sep 2020 21:43:19 +0000
Message-ID: <94917.c685149961@nixpkgs.nixlore.dev>
In-Reply-To: <94917@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#issuecomment-685149961
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I found the issue: it comes from the `ca_file` default.

NixOS's system ca bundle is pointing to `/etc/ssl/certs/ca-certificates.crt`. Pointing to this location is the best we can do for now. See https://github.com/NixOS/nixpkgs/issues/8247 for more context.

So overall, once we apply the following patch, we'll be good to go (manually tested on my personal infra).

```diff
diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
index 0c90d46cabf..ac37e03446f 100644
--- a/nixos/modules/services/networking/biboumi.nix
+++ b/nixos/modules/services/networking/biboumi.nix
@@ -42,7 +42,7 @@ in
           };
           options.ca_file = mkOption {
             type = types.path;
-            default = "" + etc."ssl/certs/ca-certificates.crt".source;
+            default = "/etc/ssl/certs/ca-certificates.crt";
             description = ''
               Specifies which file should be used as the list of trusted CA
               when negociating a TLS session.
@@ -58,7 +58,6 @@ in
           };
           options.hostname = mkOption {
             type = types.str;
-            default = "biboumi.${config.networking.domain}";
             example = "biboumi.example.org";
             description = ''
               The hostname served by the XMPP gateway.
```

We'll probably want to add some rudimentary testing in a subsequent PR. As we can see with these eval failures, there are a lot of moving parts here, it might turn into a pain to maintain.
