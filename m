From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Tue, 08 Nov 2022 14:25:14 +0000
Message-ID: <119444.c1307304363@nixpkgs.nixlore.dev>
In-Reply-To: <119444@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#issuecomment-1307304363
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coderfromhere Very sorry to take so long to reply.

Instead of using `packageOverrides`, I'd suggest using [overlays](https://nixos.wiki/wiki/Overlays). An overlay to use the latest version of Gradle with a given JDK would look like this:

```nix
(self: super: {
  gradle = super.gradle.override { inherit java; };
})
```

The above example requires a variable `java` to reference the JDK. An overlay without such a parameter could look like this:

```nix
(self: super: {
  gradle = super.gradle.override { java = super.jdk8; };
})
```

See also the [arguments here](https://github.com/NixOS/nixpkgs/blob/a1afda012554c2db0d58e55400dbe239efd0e268/pkgs/development/tools/build-managers/gradle/default.nix#L29-L37).
