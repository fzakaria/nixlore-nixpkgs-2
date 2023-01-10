From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Tue, 10 Jan 2023 10:52:12 +0000
Message-ID: <205299.c1377070635@nixpkgs.nixlore.dev>
In-Reply-To: <205299@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#issuecomment-1377070635
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails (on Arm) because Gradle omits platform from paths:

```
> Could not find javafx-graphics-19-linux.jar (org.openjfx:javafx-graphics:19).
        Searched in the following locations:
            file:/nix/store/6lj10zcsavm3cdjcsmr78mqa190a7wvk-jabref-deps-5.9/org/openjfx/javafx-graphics/19/javafx-graphics-19-linux.jar
```

While the file is at 
```
/nix/store/6lj10zcsavm3cdjcsmr78mqa190a7wvk-jabref-deps-5.9/org/openjfx/javafx-graphics/19/javafx-graphics-19-linux-aarch64.jar 
```
