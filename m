From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-lsp: use buildGoModule
Date: Mon, 06 Jun 2022 22:13:02 +0000
Message-ID: <176616.c1147985957@nixpkgs.nixlore.dev>
In-Reply-To: <176616@nixpkgs.nixlore.dev>
References: <176616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176616#issuecomment-1147985957
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes `vendorSha256` is null here because the source repository already has a `./vendor` directory with vendored dependencies. If I'm understanding Go's build system and `buildGoModule` correctly, these dependencies are already present and not being pulled during build phase, and thus reproducible, given that changes in vendor would reflect in the tarball/git repo's hash.

I can do something like this:
```diff
diff --git i/pkgs/development/tools/misc/terraform-lsp/default.nix w/pkgs/development/tools/misc/terraform-lsp/default.nix
index 1f35f769623..ce8f5c08fcf 100644
--- i/pkgs/development/tools/misc/terraform-lsp/default.nix
+++ w/pkgs/development/tools/misc/terraform-lsp/default.nix
@@ -14,7 +14,8 @@ buildGoModule rec {
     sha256 = "111350jbq0dp0qhk48j12hrlisd1fwzqpcv357igrbqf6ki7r78q";
   };
 
-  vendorSha256 = null;
+  deleteVendor = true;
+  vendorSha256 = "sha256-0CdGQ4wwFyY7GQ1pm6aZ9jGx1D+ST6Hbq9NxJuCPJYE=";
 
   ldflags = [ "-s" "-w" "-X main.Version=${version}" "-X main.GitCommit=${src.rev}" ];
```

Which would delete vendored dependencies, repopulate them, and then check for their hash. But I honestly think that this is a bit excessive and gives us nothing of value since we have already checked for the source's hash.
