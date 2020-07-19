From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapui: 5.5.0 -> 5.6.0
Date: Sun, 19 Jul 2020 06:42:35 +0000
Message-ID: <93433.r451103638@nixpkgs.nixlore.dev>
In-Reply-To: <93433@nixpkgs.nixlore.dev>
References: <93433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93433#pullrequestreview-451103638
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found several issues with this derivation (may not just be this update):

* The bytecode is newer than that supported by `jdk`. This probably needs to be bumped up to `jdk11`:

```
Error: A JNI error has occurred, please check your installation and try again
Exception in thread "main" java.lang.UnsupportedClassVersionError: com/eviware/soapui/tools/JfxrtLocator has been compiled by a more recent version of the Java Runtime (class file version 53.0), this version of the Java Runtime only recognizes class file versions up to 52.0
```

* The program calls various utilities from `coreutils`, so it does not run in a pure environment. `coreutils` should probably be added in a wrapper.

* The application tries to write in the Nix store:

```
06:38:05,068 INFO  [DefaultSoapUICore] Creating new settings at [/nix/store/2dbz9kk62safs64ia5s69d8da70aspjz-soapui-5.6.0/share/java/bin/?/soapui-settings.xml]
```

Even after fixing the first two issues, the application does not actually start (is stuck in the splash screen).

@Gerschtli : perhaps you could have a look at these issues?
