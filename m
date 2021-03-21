From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Sun, 21 Mar 2021 23:02:52 +0000
Message-ID: <117116.c803675716@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-803675716
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, there is an issue with the current approach of separating dart and flutter. That is, the dart compiler cannot find flutter by default (i.e. if you add both flutter and dart to a mkShell).

This is sometimes needed, for example when running

```
$ dart pub outdated --mode=null-safety
Package doesn't exist (the Flutter SDK is not available).
```

Running the same command as `flutter pub outdated --mode=null-safety` works.

Is there an easy way to "enter" the flutter's fhsEnv? That would allow to have a working dart and could also be handy for development, I believe.
