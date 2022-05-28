From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Orbit
Date: Sat, 28 May 2022 18:08:08 +0000
Message-ID: <94555.c1140307317@nixpkgs.nixlore.dev>
In-Reply-To: <94555@nixpkgs.nixlore.dev>
References: <94555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94555#issuecomment-1140307317
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the Cura 3D slicer's new 5.0 release also uses `conan` now.

Trying to upgrade to it in nixpkgs, I get this issue: https://github.com/Ultimaker/CuraEngine/issues/1650

Excerpt:

```
CMake Error at CMakeLists.txt:262 (add_library):
  The target name "clipper::clipper" is reserved or not valid for certain
  CMake features, such as generator expressions, and may result in undefined
  behavior.
```

Is there any info by now on how to package applications that work this way?

I don't really understand what's going on here; is `::` illegal in CMake `add_library()` syntax and Conan makes it legal somehow? Or is this just a very bad error message for CMake not finding a required dependency?

The apparently invalid `clipper::clipper` usage was added here:

https://github.com/Ultimaker/CuraEngine/commit/07a3e1bd16bddeefae982afe27a61d74c6b0714d#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR264

But in the most recent post-release-tag commits, it already changed:

https://github.com/Ultimaker/CuraEngine/commit/bb9ad578abc949c474db7a0677a355ad379ae585#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL262
