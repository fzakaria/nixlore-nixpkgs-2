From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 08:56:38 +0000
Message-ID: <229770.rc1184738025@nixpkgs.nixlore.dev>
In-Reply-To: <229770.rc1184523515@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.rc1184523515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1184738025
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
> @@ -0,0 +1,58 @@
> [...]
> +  vendorHash = "sha256-Atm7zfnDambN/BmmUf4BG0yUz/y6xWzf0reDw3Ad41s=";
> +}
> +```
> +
> +## Flutter packages {#ssec-dart-flutter}
> +
> +The function `buildFlutterPackage` builds Flutter applications.
> +

@gilice I would refer to the `pubspec.lock` documentation in `buildDartPackage` here, as the behavior is the same for regular Dart applications.

```suggestion
The deps.json file must always provided when packaging in Nixpkgs. It will be generated and printed if the derivation is attempted to be built without one. Alternatively, `autoDepsList` may be set to `true` when outside of Nixpkgs, as it relies on import-from-derivation.
A `pubspec.lock` file must be available. See the [Dart documentation](#ssec-dart-package) for more details.
```
