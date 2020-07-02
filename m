From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 5.6.4 -> 6.5.1
Date: Thu, 02 Jul 2020 23:38:05 +0000
Message-ID: <92103.rc449310437@nixpkgs.nixlore.dev>
In-Reply-To: <92103.patch.c1a3a55fe6ef@nixpkgs.nixlore.dev>
References: <92103@nixpkgs.nixlore.dev> <92103.patch.c1a3a55fe6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92103#discussion_r449310437
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -51,7 +51,17 @@ rec {
> [...]
> +  gradle_latest = gradle_6_5;
> +
> +  gradle_6_5 = gradleGen rec {
> +    name = "gradle-6.5.1";
> +    nativeVersion = "0.22";
> +
> +    src = fetchurl {
> +      url = "http://services.gradle.org/distributions/${name}-bin.zip";

I get a 403:
```
builder for '/nix/store/v34wfmafk54chdkascgsycwmsdnw1ypc-gradle-6.5.1-bin.zip.drv' failed with exit code 1; last 7 log lines:

  trying http://services.gradle.org/distributions/gradle-6.5.1-bin.zip
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 403 Forbidden
  error: cannot download gradle-6.5.1-bin.zip from any mirror
```
