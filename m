From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter build apk` fails
Date: Tue, 15 Aug 2023 10:20:07 +0000
Message-ID: <231247.c1678717351@nixpkgs.nixlore.dev>
In-Reply-To: <231247@nixpkgs.nixlore.dev>
References: <231247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231247#issuecomment-1678717351
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it. In my nix file I forgot to include `-Dorg.gradle.project.android.aapt2FromMavenOverride`, i.e., I was using

```
    {
      name = "GRADLE_OPTS";
      value = "${android-sdk}/share/android-sdk/build-tools/33.0.2/aapt2";
    }
```

instead of:

```
    {
      name = "GRADLE_OPTS";
      value = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${android-sdk}/share/android-sdk/build-tools/33.0.2/aapt2";
    }
```
