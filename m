From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: rewrite to build native image instead of downloading
Date: Thu, 01 Dec 2022 03:03:12 +0000
Message-ID: <203844.c1333092414@nixpkgs.nixlore.dev>
In-Reply-To: <203844@nixpkgs.nixlore.dev>
References: <203844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203844#issuecomment-1333092414
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, I see we'll have to add some of these configs from bloop's build. On linux:

```
No server running at 127.0.0.1:8212, let's fire one...
Resolving ch.epfl.scala:bloop-frontend_2.12:1.5.4...
error: Unexpected error when resolving Bloop server via coursier!
error: Error downloading ch.epfl.scala:bloop-frontend_2.12:1.5.4
  not found: /root/.ivy2/local/ch.epfl.scala/bloop-frontend_2.12/1.5.4/ivys/ivy.xml
  download error: Caught java.net.MalformedURLException (Accessing an URL protocol that was not enabled. The URL protocol https is supported but not enabled by default. It must be enabled by adding the --enable-url-protocols=https option to the native-image command.) while downloading https://repo1.maven.org/maven2/ch/epfl/scala/bloop-frontend_2.12/1.5.4/bloop-frontend_2.12-1.5.4.pom
bloop.shaded.coursierapi.error.SimpleResolutionError$1: Error downloading ch.epfl.scala:bloop-frontend_2.12:1.5.4
  not found: /root/.ivy2/local/ch.epfl.scala/bloop-frontend_2.12/1.5.4/ivys/ivy.xml
  download error: Caught java.net.MalformedURLException (Accessing an URL protocol that was not enabled. The URL protocol https is supported but not enabled by default. It must be enabled by adding the --enable-url-protocols=https option to the native-image command.) while downloading https://repo1.maven.org/maven2/ch/epfl/s
```
