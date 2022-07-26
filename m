From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddosify: 0.8.0 -> 0.8.1
Date: Tue, 26 Jul 2022 05:57:18 +0000
Message-ID: <182773.rc929552738@nixpkgs.nixlore.dev>
In-Reply-To: <182773.rc928466516@nixpkgs.nixlore.dev>
References: <182773@nixpkgs.nixlore.dev> <182773.rc928466516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182773#discussion_r929552738
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ddosify/default.nix b/pkgs/development/tools/ddosify/default.nix
> @@ -2,20 +2,22 @@
> [...]
>  
>    vendorSha256 = "sha256-mq82KNa01gHvW+RUREra+ysaJ1YWIwX0v/uYMxmFN4M=";
>  
>    ldflags = [
>      "-s -w"
>      "-X main.GitVersion=${version}"
> +    "-X main.GitCommit=${version}"
> +    "-X main.BuildDate=1970-01-01T00:00:00"

> Ah, I see why, all flags are a bit wrong because they're not split correctly. It should be
> 
> ```
>    "-s" "-w"
>    "-X" "main..... 
> ```

I should trust less in my sleepy version, but I still have problems with below diff:

```
diff --git a/pkgs/development/tools/ddosify/default.nix b/pkgs/development/tools/ddosify/default.nix
index e54bea0fc18..12d9f036a32 100644
--- a/pkgs/development/tools/ddosify/default.nix
+++ b/pkgs/development/tools/ddosify/default.nix
@@ -14,10 +14,10 @@ buildGoModule rec {
   vendorSha256 = "sha256-mq82KNa01gHvW+RUREra+ysaJ1YWIwX0v/uYMxmFN4M=";
 
   ldflags = [
-    "-s -w"
+    "-s" "-w"
     "-X main.GitVersion=${version}"
     "-X main.GitCommit=${version}"
-    "-X main.BuildDate=1970-01-01T00:00:00"
+    "-X main.BuildDate=1970-01-01T00:00:00Z"
   ];
 
   # TestCreateHammerMultipartPayload error occurred - Get "https://upload.wikimedia.org/wikipedia/commons/b/bd/Test.svg"
```

EDIT: For reference https://github.com/ddosify/ddosify/search?q=date
