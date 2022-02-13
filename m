From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad-pack: init at nightly
Date: Sun, 13 Feb 2022 20:22:29 +0000
Message-ID: <154319.rc805410243@nixpkgs.nixlore.dev>
In-Reply-To: <154319.patch.a0832a117a65@nixpkgs.nixlore.dev>
References: <154319@nixpkgs.nixlore.dev> <154319.patch.a0832a117a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154319#discussion_r805410243
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad-pack/default.nix b/pkgs/applications/networking/cluster/nomad-pack/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    inherit rev;
> +    sha256 = "sha256-0hvnGdUT72sWvMER67ZBxcC+VTbuFMIos2NudOjeTB8=";
> +  };
> +
> +  vendorSha256 = "sha256-wmoXZIogKj4i9+AsEjY7QaT2Tn4LQyGQcEFHrRO0W9s=";
> +
> +  # skip running go tests as they fail due to read-only filesystem
> +  doCheck = false;

When you fixup the `HOME`, so it can write there you get a different picture.

```patch
diff --git a/pkgs/applications/networking/cluster/nomad-pack/default.nix b/pkgs/applications/networking/cluster/nomad-pack/default.nix
index 1fc077d8748..2bef13e32e1 100644
--- a/pkgs/applications/networking/cluster/nomad-pack/default.nix
+++ b/pkgs/applications/networking/cluster/nomad-pack/default.nix
@@ -17,8 +17,11 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-wmoXZIogKj4i9+AsEjY7QaT2Tn4LQyGQcEFHrRO0W9s=";
 
-  # skip running go tests as they fail due to read-only filesystem
-  doCheck = false;
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  doCheck = true;
 
   doInstallCheck = true;
   installCheckPhase = ''
```

Now it tries to download things from the internet.

```
error downloading 'https://github.com/hashicorp/nomad-pack-community-registry.git': git must be available and on the PATH
```

Best to update that comment, to clarify that it needs internet access.
