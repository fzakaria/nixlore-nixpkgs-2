From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 08:50:58 +0000
Message-ID: <229770.rc1184731161@nixpkgs.nixlore.dev>
In-Reply-To: <229770.patch.d161ef5631ae@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.patch.d161ef5631ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1184731161
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
> @@ -0,0 +1,58 @@
> [...]
> +It fetches its Dart dependencies automatically through `fetchDartDeps`, and (through a series of hooks) builds and installs the executables specified in the pubspec file. The hooks can be used in other derivations, if needed. The phases can also be overriden to do something different than installing binaries.
> +
> +If you are packaging a flutter desktop application, use [`buildFlutterPackage`](#ssec-dart-flutter) instead.
> +
> +- `vendorHash`: is the hash of the output of the dependency fetcher derivation.
> +    To obtain it, simply set it to `lib.fakeHash` (or omit it) and run the build ([more details here](#sec-source-hashes)).
> +- If the upstream source is missing a `pubspec.lock` file, you'll have to vendor one and specify it using `pubspecLockFile`.
> +- The dart commands run can be overriden through `pubGetScript` and `compileScript`, you can also add flags with the `dart*Flags` attributes.

```suggestion
- The `dart` commands run can be overriden through `pubGetScript` and `compileScript`, you can also add flags with the `dart*Flags` attributes.
```
