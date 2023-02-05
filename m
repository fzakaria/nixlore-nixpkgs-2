From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentsdb: 2.4.0 -> 2.4.1
Date: Sun, 05 Feb 2023 03:04:33 +0000
Message-ID: <213485.c1416909610@nixpkgs.nixlore.dev>
In-Reply-To: <213485@nixpkgs.nixlore.dev>
References: <213485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213485#issuecomment-1416909610
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I finally got around to test your fetchMavenArtifact changes, and they are fine!

I tested

```
fetchMavenArtifact {
      inherit repos;
      artifactId = "javafx-base";
      groupId = "org.openjfx";
      sha512 = "4f0d4cdd354204acced0a0a9c3537bf2aa534e24e84c3e7a75fcf5d749adb9ccc5a3b1d5584e8491f59dce54682be828accac09f5a3f456f72665b5591584f34";
      version = "14";
      classifier = "mac";
    };
  ```
   And it fetches the correct jar
   ```
   these 3 derivations will be built:
  /nix/store/6h2ia3z6mflyf3z8n32gxyswq3qn76nq-org_openjfx_javafx-base-14.jar.drv
  /nix/store/y24vdxrrn0ysis6akc3c878hb0y4msyk-org_openjfx_javafx-base-14.jar.drv
  /nix/store/1lgn8fsylbcxj7a005q16jmkd7hak8ih-clj2nixTest.drv
building '/nix/store/6h2ia3z6mflyf3z8n32gxyswq3qn76nq-org_openjfx_javafx-base-14.jar.drv'...
building '/nix/store/y24vdxrrn0ysis6akc3c878hb0y4msyk-org_openjfx_javafx-base-14.jar.drv'...

trying http://jcenter.bintray.com/org/openjfx/javafx-base/14/javafx-base-14-mac.jar

trying http://jcenter.bintray.com/org/openjfx/javafx-base/14/javafx-base-14.jar
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (56) Recv failure: Connection reset by peer
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (52) Empty reply from server

trying https://repo1.maven.org/maven2/org/openjfx/javafx-base/14/javafx-base-14.jar

trying https://repo1.maven.org/maven2/org/openjfx/javafx-base/14/javafx-base-14-mac.jar
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   302  100   302    0     0   2826      0 --:--:-- --:--:-- --:--:--  2849
100  733k  100  733k    0     0  3305k      0 --:--:-- --:--:-- --:--:-- 3319k
building '/nix/store/1lgn8fsylbcxj7a005q16jmkd7hak8ih-clj2nixTest.drv'...
building
/nix/store/pql27y38342rrs3r2krrrd2m6avap3w9-clj2nixTest
```

LGTM!
