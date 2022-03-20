From: "lewalkingdad" <lewalkingdad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.27 -> 3.0.0
Date: Sun, 20 Mar 2022 02:15:29 +0000
Message-ID: <149083.c1073150267@nixpkgs.nixlore.dev>
In-Reply-To: <149083@nixpkgs.nixlore.dev>
References: <149083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149083#issuecomment-1073150267
X-GitHub-Login: lewalkingdad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/darwin-maintainers can any aarch64 users test this out on their machines?

@willcohen  I gave it a try but it fails to download JDK 17 (it looks like the URL is not correct (404)):

```
 nix-build -A emscripten                                                              [52b52c1abd9]
these 4 derivations will be built:
  /nix/store/3r6lws6wmxlz5a7m6fz7g1xq8y7rhyh0-zulu17.30.19-ca-jdk17.0.1-macosx_aarch64.tar.gz.drv
  /nix/store/329z1k156hiss99wgfaysmf04gr5w1cj-zulu17.30.19-ca-jdk-17.0.1.drv
  /nix/store/f5jz7323ddhcc4kzj5z7wmp8xm1wdxl3-closure-compiler-20210808.drv
  /nix/store/0m1wsd14jvrlkc42mmf87fkh65lnzghn-emscripten-3.0.0.drv
building '/nix/store/3r6lws6wmxlz5a7m6fz7g1xq8y7rhyh0-zulu17.30.19-ca-jdk17.0.1-macosx_aarch64.tar.gz.drv'...

trying https://cdn.azul.com/zulu/bin/zulu17.30.19-ca-jdk17.0.1-macosx_aarch64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download zulu17.30.19-ca-jdk17.0.1-macosx_aarch64.tar.gz from any mirror
error: builder for '/nix/store/3r6lws6wmxlz5a7m6fz7g1xq8y7rhyh0-zulu17.30.19-ca-jdk17.0.1-macosx_aarch64.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://cdn.azul.com/zulu/bin/zulu17.30.19-ca-jdk17.0.1-macosx_aarch64.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download zulu17.30.19-ca-jdk17.0.1-macosx_aarch64.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/3r6lws6wmxlz5a7m6fz7g1xq8y7rhyh0-zulu17.30.19-ca-jdk17.0.1-macosx_aarch64.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/329z1k156hiss99wgfaysmf04gr5w1cj-zulu17.30.19-ca-jdk-17.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0m1wsd14jvrlkc42mmf87fkh65lnzghn-emscripten-3.0.0.drv' failed to build
```


I checked the CDN from where it tries to get the JDK for aarch64-darwin and for the the `17.30` version there is either `17.30.15` or `17.30.51`
